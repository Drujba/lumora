/// Framework-agnostic view of the signed-in user, decoupled from Supabase's
/// `User` type so the rest of the app never depends on it directly.
class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.isAnonymous,
  });

  final String id;
  final String? email;
  final bool isAnonymous;
}
