import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:lumora/app/app.dart';
import 'package:lumora/core/services/shared_preferences_provider.dart';
import 'package:lumora/features/splash/application/splash_controller.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('renders the splash screen with the app name', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashDestinationProvider.overrideWith((ref) async => '/onboarding'),
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: const LumoraApp(),
      ),
    );

    expect(find.text('Lumora'), findsOneWidget);

    // Let the splash entrance animation's delayed timer fire before the
    // test tears down, otherwise the binding flags it as a leaked timer.
    await tester.pump(const Duration(seconds: 1));
  });
}
