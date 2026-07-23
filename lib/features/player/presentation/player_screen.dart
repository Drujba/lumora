import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/network/result.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../stories/application/story_providers.dart';
import '../application/sleep_timer_controller.dart';
import 'player_args.dart';
import 'widgets/sleep_timer_sheet.dart';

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

  @override
  void initState() {
    super.initState();
    _loadAudio();
  }

  Future<void> _loadAudio() async {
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

  @override
  Widget build(BuildContext context) {
    ref.listen<SleepTimerState>(sleepTimerControllerProvider, (previous, next) {
      if (previous != null && next.expiredToken != previous.expiredToken) {
        unawaited(_fadeOutOnTimerExpiry());
      }
    });
    final sleepTimerRemaining = ref.watch(
      sleepTimerControllerProvider.select((state) => state.remaining),
    );
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(
        title: Text(
          widget.args.story.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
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
              : _PlayerControls(
                  player: _player,
                  voice: widget.args.audio.voice,
                  sleepTimerRemaining: sleepTimerRemaining,
                  l10n: l10n,
                ),
        ),
      ),
    );
  }
}

class _PlayerControls extends StatelessWidget {
  const _PlayerControls({
    required this.player,
    required this.voice,
    required this.sleepTimerRemaining,
    required this.l10n,
  });

  final AudioPlayer player;
  final String voice;
  final Duration? sleepTimerRemaining;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 160,
          height: 160,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: AppColors.moonGlowGradient),
          ),
          child: const Icon(
            Icons.nights_stay_rounded,
            size: 64,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(voice, style: textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xl),
        StreamBuilder<Duration?>(
          stream: player.durationStream,
          builder: (context, durationSnapshot) {
            final duration = durationSnapshot.data ?? Duration.zero;
            final durationMs = duration.inMilliseconds > 0
                ? duration.inMilliseconds.toDouble()
                : 1.0;

            return StreamBuilder<Duration>(
              stream: player.positionStream,
              builder: (context, positionSnapshot) {
                final rawPosition = positionSnapshot.data ?? Duration.zero;
                final positionMs = rawPosition.inMilliseconds.toDouble().clamp(
                  0.0,
                  durationMs,
                );

                return Column(
                  children: [
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: AppColors.accentPrimary,
                        inactiveTrackColor: AppColors.surfaceElevated,
                        thumbColor: AppColors.accentPrimary,
                        overlayColor: AppColors.accentPrimary.withValues(
                          alpha: 0.2,
                        ),
                      ),
                      child: Slider(
                        min: 0,
                        max: durationMs,
                        value: positionMs,
                        onChanged: (value) =>
                            player.seek(Duration(milliseconds: value.round())),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDuration(
                              Duration(milliseconds: positionMs.round()),
                            ),
                            style: textTheme.bodySmall,
                          ),
                          Text(
                            _formatDuration(duration),
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
        const SizedBox(height: AppSpacing.lg),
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
        if (sleepTimerRemaining != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.sleepTimerRemaining(_formatRemaining(sleepTimerRemaining!)),
            style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted),
          ),
        ],
      ],
    );
  }
}

String _formatRemaining(Duration duration) {
  final minutes = duration.inMinutes.toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

String _formatDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}
