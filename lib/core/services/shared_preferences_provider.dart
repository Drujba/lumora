import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in `main()` with the resolved instance once
/// `SharedPreferences.getInstance()` completes, since Riverpod providers
/// must be synchronous to be read outside of async widgets.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main() '
    'with a resolved SharedPreferences instance.',
  );
});
