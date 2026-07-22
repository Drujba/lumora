import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/application/auth_providers.dart';
import 'widgets/create_story_card.dart';
import 'widgets/your_stories_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateChangesProvider).value;
    final textTheme = Theme.of(context).textTheme;
    final displayName = (user == null || user.isAnonymous)
        ? 'Sleep well tonight'
        : (user.email ?? 'Sleep well tonight');

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.md),
              Text(_greetingForHour(DateTime.now().hour), style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.xxs),
              Text(displayName, style: textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.xl),
              const CreateStoryCard(),
              const SizedBox(height: AppSpacing.xl),
              const YourStoriesSection(),
            ],
          ),
        ),
      ),
    );
  }
}

String _greetingForHour(int hour) {
  if (hour < 12) return 'Good morning';
  if (hour < 17) return 'Good afternoon';
  return 'Good evening';
}
