/// Optional preset for [GenerateStoryScreen], passed via GoRouter `extra`
/// when arriving from a Discover mood or collection tap.
class GenerateStoryArgs {
  const GenerateStoryArgs({this.mood, this.theme});

  final String? mood;
  final String? theme;
}
