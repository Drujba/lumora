import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lumora/features/auth/application/auth_providers.dart';
import 'package:lumora/features/home/presentation/home_screen.dart';
import 'package:lumora/l10n/generated/app_localizations.dart';

import '../auth/fake_auth_repository.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('shows a guest greeting and the create-story card', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text("Let's find a story to drift off to."), findsOneWidget);
    expect(
      find.text('What would you like to dream about tonight?'),
      findsOneWidget,
    );
  });
}
