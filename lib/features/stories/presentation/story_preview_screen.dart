import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/story.dart';

class StoryPreviewScreen extends StatelessWidget {
  const StoryPreviewScreen({super.key, required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(title: const Text('Your Story')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(story.title, style: textTheme.displayMedium),
              const SizedBox(height: AppSpacing.sm),
              Text(story.summary, style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.xl),
              Text(
                story.content,
                style: textTheme.bodyLarge?.copyWith(height: 1.8),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}
