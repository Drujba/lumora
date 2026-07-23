import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lumora/core/theme/app_theme.dart';
import 'package:lumora/features/auth/application/auth_providers.dart';
import 'package:lumora/features/auth/presentation/auth_screen.dart';
import 'package:lumora/l10n/generated/app_localizations.dart';

import 'fake_auth_repository.dart';

void main() {
  late FakeAuthRepository fakeRepository;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() {
    fakeRepository = FakeAuthRepository();
  });

  Widget buildSubject() {
    final router = GoRouter(
      initialLocation: '/auth',
      routes: [
        GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
        GoRoute(
          path: '/home',
          builder: (context, state) => const Scaffold(body: Text('Home')),
        ),
      ],
    );

    return ProviderScope(
      overrides: [authRepositoryProvider.overrideWithValue(fakeRepository)],
      child: MaterialApp.router(
        theme: AppTheme.dark,
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }

  testWidgets('shows validation errors on empty submit', (tester) async {
    await tester.pumpWidget(buildSubject());

    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Password must be at least 6 characters'), findsOneWidget);
  });

  testWidgets('continuing as guest navigates to home', (tester) async {
    await tester.pumpWidget(buildSubject());

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('shows an error message when sign-in fails', (tester) async {
    fakeRepository.shouldFail = true;
    fakeRepository.failureMessage = 'Invalid credentials';

    await tester.pumpWidget(buildSubject());

    await tester.enterText(
      find.byType(TextFormField).first,
      'user@example.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'password123');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid credentials'), findsOneWidget);
  });
}
