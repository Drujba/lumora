import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';

import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/network/result.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../favorites/application/favorites_controller.dart';
import '../../stories/application/story_providers.dart';
import '../../stories/domain/story.dart';
import '../../stories/presentation/story_options.dart';
import '../../stories/presentation/widgets/story_cover_art.dart';
import '../application/offline_audio_providers.dart';
import '../application/sleep_timer_controller.dart';
import 'player_args.dart';
import 'widgets/sleep_timer_sheet.dart';
import 'widgets/waveform_progress_bar.dart';

const _playbackSpeeds = [0.75, 1.0, 1.25, 1.5];

class PlayerScreen extends ConsumerStatefulWidget {
  const PlayerScreen({super.key, required this.args});

  final PlayerArgs args;

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen> {
  final _player = AudioPlayer();
  bool _isLoading = true;
  String? _errorMessage;
  bool _isDownloading = false;
  bool _isDownloaded = false;
  double _speed = 1.0;

  @override
  void initState() {
    super.initState();
    _isDownloaded = ref.read(
      offlineAudioRepositoryProvider,
    ).isDownloaded(widget.args.story.id);
    _loadAudio();
  }

  Future<void> _loadAudio() async {
    final localPath = await ref
        .read(offlineAudioRepositoryProvider)
        .localPathIfDownloaded(widget.args.story.id);

    if (!mounted) return;

    if (localPath != null) {
      try {
        await _player.setFilePath(localPath);
        if (mounted) setState(() => _isLoading = false);
        unawaited(_player.play());
        return;
      } catch (_) {
        // Fall through to streaming if the local copy is unreadable.
      }
    }

    final result = await ref
        .read(audioStorageServiceProvider)
        .getPlaybackUrl(widget.args.audio.audioPath);

    if (!mounted) return;

    switch (result) {
      case Ok(:final value):
        try {
          await _player.setUrl(value);
          if (mounted) setState(() => _isLoading = false);
          unawaited(_player.play());
        } catch (_) {
          if (mounted) {
            setState(() {
              _isLoading = false;
              _errorMessage = 'Could not load the audio.';
            });
          }
        }
      case Err(:final failure):
        setState(() {
          _isLoading = false;
          _errorMessage = failure.message;
        });
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _fadeOutOnTimerExpiry() async {
    const steps = 20;
    const stepDuration = Duration(milliseconds: 150);

    for (var step = steps; step >= 0; step--) {
      if (!mounted) return;
      await _player.setVolume(step / steps);
      await Future<void>.delayed(stepDuration);
    }

    if (!mounted) return;
    await _player.pause();
    await _player.setVolume(1);
  }

  void _cycleSpeed() {
    final currentIndex = _playbackSpeeds.indexOf(_speed);
    final next = _playbackSpeeds[(currentIndex + 1) % _playbackSpeeds.length];
    setState(() => _speed = next);
    _player.setSpeed(next);
  }

  Future<void> _downloadForOffline() async {
    if (_isDownloading || _isDownloaded) return;
    setState(() => _isDownloading = true);

    final urlResult = await ref
        .read(audioStorageServiceProvider)
        .getPlaybackUrl(widget.args.audio.audioPath);

    switch (urlResult) {
      case Ok(:final value):
        try {
          final response = await http.get(Uri.parse(value));
          if (response.statusCode == 200) {
            await ref
                .read(offlineAudioRepositoryProvider)
                .download(widget.args.story.id, response.bodyBytes);
            if (mounted) {
              setState(() {
                _isDownloading = false;
                _isDownloaded = true;
              });
            }
          } else if (mounted) {
            setState(() => _isDownloading = false);
          }
        } catch (_) {
          if (mounted) setState(() => _isDownloading = false);
        }
      case Err():
        if (mounted) setState(() => _isDownloading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SleepTimerState>(sleepTimerControllerProvider, (
      previous,
      next,
    ) {
      if (previous != null && next.expiredToken != previous.expiredToken) {
        unawaited(_fadeOutOnTimerExpiry());
      }
    });
    final sleepTimerRemaining = ref.watch(
      sleepTimerControllerProvider.select((state) => state.remaining),
    );
    final l10n = AppLocalizations.of(context)!;
    final story = widget.args.story;
    final isFavorite =
        ref.watch(favoritesControllerProvider).value?.contains(story.id) ??
        false;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              l10n.nowPlayingOverline.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall,
            ),
            Text(themeLabel(l10n, story.theme), style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.sleepTimerTooltip,
            icon: Icon(
              sleepTimerRemaining != null
                  ? Icons.bedtime_rounded
                  : Icons.bedtime_outlined,
              color: sleepTimerRemaining != null ? AppColors.accentGlow : null,
            ),
            onPressed: () => SleepTimerSheet.show(context),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: _isLoading
              ? const Center(child: LoadingIndicator())
              : _errorMessage != null
              ? Center(child: ErrorView(message: _errorMessage!))
              : _PlayerBody(
                  player: _player,
                  story: story,
                  voice: widget.args.audio.voice,
                  sleepTimerRemaining: sleepTimerRemaining,
                  speed: _speed,
                  isFavorite: isFavorite,
                  isDownloaded: _isDownloaded,
                  isDownloading: _isDownloading,
                  onToggleFavorite: () => ref
                      .read(favoritesControllerProvider.notifier)
                      .toggle(story.id),
                  onCycleSpeed: _cycleSpeed,
                  onDownload: _downloadForOffline,
                  l10n: l10n,
                ),
        ),
      ),
    );
  }
}

class _PlayerBody extends StatelessWidget {
  const _PlayerBody({
    required this.player,
    required this.story,
    required this.voice,
    required this.sleepTimerRemaining,
    required this.speed,
    required this.isFavorite,
    required this.isDownloaded,
    required this.isDownloading,
    required this.onToggleFavorite,
    required this.onCycleSpeed,
    required this.onDownload,
    required this.l10n,
  });

  final AudioPlayer player;
  final Story story;
  final String voice;
  final Duration? sleepTimerRemaining;
  final double speed;
  final bool isFavorite;
  final bool isDownloaded;
  final bool isDownloading;
  final VoidCallback onToggleFavorite;
  final VoidCallback onCycleSpeed;
  final VoidCallback onDownload;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: StoryCoverArt(
              theme: story.theme,
              borderRadius: BorderRadius.circular(AppRadius.large),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              themeLabel(l10n, story.theme).toUpperCase(),
              style: textTheme.labelSmall,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            story.title,
            textAlign: TextAlign.center,
            style: textTheme.headlineLarge,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '${l10n.narratedBy(voice)} · ${l10n.minutesShort(story.lengthMinutes)}',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          StreamBuilder<Duration?>(
            stream: player.durationStream,
            builder: (context, durationSnapshot) {
              final duration = durationSnapshot.data ?? Duration.zero;

              return StreamBuilder<Duration>(
                stream: player.positionStream,
                builder: (context, positionSnapshot) {
                  final position = positionSnapshot.data ?? Duration.zero;
                  final progress = duration.inMilliseconds > 0
                      ? position.inMilliseconds / duration.inMilliseconds
                      : 0.0;

                  return Column(
                    children: [
                      WaveformProgressBar(
                        seed: story.id,
                        progress: progress,
                        onSeek: (fraction) => player.seek(
                          Duration(
                            milliseconds: (duration.inMilliseconds * fraction)
                                .round(),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_formatDuration(position), style: textTheme.bodySmall),
                          Text(
                            '-${_formatDuration(duration - position)}',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  );
                },
              );
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                iconSize: 36,
                color: AppColors.textSecondary,
                icon: const Icon(Icons.replay_10_rounded),
                onPressed: () => player.seek(
                  player.position - const Duration(seconds: 10),
                ),
              ),
              const SizedBox(width: AppSpacing.lg),
              StreamBuilder<PlayerState>(
                stream: player.playerStateStream,
                builder: (context, snapshot) {
                  final playing = snapshot.data?.playing ?? false;
                  return IconButton(
                    iconSize: 72,
                    color: AppColors.accentPrimary,
                    icon: Icon(
                      playing
                          ? Icons.pause_circle_filled_rounded
                          : Icons.play_circle_filled_rounded,
                    ),
                    onPressed: () => playing ? player.pause() : player.play(),
                  );
                },
              ),
              const SizedBox(width: AppSpacing.lg),
              IconButton(
                iconSize: 36,
                color: AppColors.textSecondary,
                icon: const Icon(Icons.forward_10_rounded),
                onPressed: () => player.seek(
                  player.position + const Duration(seconds: 10),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _PillButton(
                  icon: sleepTimerRemaining != null
                      ? Icons.bedtime_rounded
                      : Icons.bedtime_outlined,
                  label: sleepTimerRemaining != null
                      ? _formatDuration(sleepTimerRemaining!)
                      : l10n.sleepTimerOff,
                  onTap: () => SleepTimerSheet.show(context),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: _PillButton(
                  icon: Icons.speed_rounded,
                  label: '${speed}x',
                  onTap: onCycleSpeed,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: _PillButton(
                  icon: isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  iconColor: isFavorite ? AppColors.error : null,
                  label: l10n.favorites,
                  onTap: onToggleFavorite,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: _PillButton(
                  icon: isDownloaded
                      ? Icons.download_done_rounded
                      : Icons.download_rounded,
                  label: isDownloaded ? l10n.downloaded : l10n.download,
                  onTap: onDownload,
                  isLoading: isDownloading,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.isLoading = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadius.medium),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.medium),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            children: [
              isLoading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: LoadingIndicator(size: 18),
                    )
                  : Icon(icon, color: iconColor ?? AppColors.textSecondary),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  final isNegative = duration.isNegative;
  final abs = duration.abs();
  final minutes = abs.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = abs.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '${isNegative ? '-' : ''}$minutes:$seconds';
}
