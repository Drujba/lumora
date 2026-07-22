/// Static copy for the story-generation form. These directly shape the
/// OpenAI prompt (unlike background sound/voice, which only matter once
/// audio generation exists, so they're deferred to that feature).
const List<String> storyMoods = ['Calm', 'Adventurous', 'Whimsical', 'Uplifting'];

const List<String> storyThemes = [
  'Enchanted Forest',
  'Ocean Voyage',
  'Outer Space',
  'Cozy Cottage',
  'Mountain Journey',
];

const List<String> storyNarrators = [
  'Gentle Guide',
  'Wise Old Owl',
  'Your Own Adventure',
];

const List<String> storyAgeRanges = [
  'Toddler (2-4)',
  'Young Child (5-7)',
  'Older Child (8-11)',
  'Teen & Adult',
];

const List<int> storyLengths = [5, 10, 15, 20];
