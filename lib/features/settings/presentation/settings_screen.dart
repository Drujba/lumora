import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../application/locale_controller.dart';
import '../domain/app_language.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final selected = ref.watch(currentAppLanguageProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: RadioGroup<AppLanguage>(
          groupValue: selected,
          onChanged: (language) {
            if (language == null) return;
            ref.read(localeControllerProvider.notifier).setLanguage(language);
          },
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xs,
                ),
                child: Text(
                  l10n.settingsLanguage,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              for (final language in AppLanguage.values)
                RadioListTile<AppLanguage>(
                  title: Text(
                    language == AppLanguage.system
                        ? l10n.settingsLanguageSystemDefault
                        : language.nativeName,
                  ),
                  value: language,
                  activeColor: AppColors.accentPrimary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
