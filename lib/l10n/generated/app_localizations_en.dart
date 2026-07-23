// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get onboardingSlide1Title => 'Drift into better sleep';

  @override
  String get onboardingSlide1Description =>
      'AI-crafted bedtime stories, written fresh for you every night.';

  @override
  String get onboardingSlide2Title => 'Choose your story';

  @override
  String get onboardingSlide2Description =>
      'Pick a mood, a theme, a narrator — Lumora writes it just for you.';

  @override
  String get onboardingSlide3Title => 'Fall asleep to a soothing voice';

  @override
  String get onboardingSlide3Description =>
      'Natural narration paired with calming soundscapes.';

  @override
  String get onboardingSlide4Title => 'Track your rest';

  @override
  String get onboardingSlide4Description =>
      'Revisit your sleep history and favorite stories anytime.';

  @override
  String get authCreateAccountTitle => 'Create your account';

  @override
  String get authWelcomeBackTitle => 'Welcome back';

  @override
  String get authCreateAccountSubtitle =>
      'Start drifting off to stories made for you.';

  @override
  String get authWelcomeBackSubtitle =>
      'Sign in to pick up where you left off.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get emailValidationError => 'Enter a valid email address';

  @override
  String get passwordValidationError =>
      'Password must be at least 6 characters';

  @override
  String get signUp => 'Sign Up';

  @override
  String get signIn => 'Sign In';

  @override
  String get authToggleToSignIn => 'Already have an account? Sign In';

  @override
  String get authToggleToSignUp => 'Don\'t have an account? Sign Up';

  @override
  String get or => 'or';

  @override
  String get continueAsGuest => 'Continue as Guest';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get sleepWellTonight => 'Sleep well tonight';

  @override
  String get createStoryCardTitle => 'Create a new story';

  @override
  String get createStoryCardSubtitle =>
      'Pick a mood, a theme, a narrator — Lumora will write it just for you.';

  @override
  String get yourStories => 'Your Stories';

  @override
  String get noStoriesYet => 'No stories yet — create your first one above.';

  @override
  String get couldNotLoadStories => 'Could not load your stories.';

  @override
  String get navHome => 'Home';

  @override
  String get favorites => 'Favorites';

  @override
  String get noFavoritesYet =>
      'No favorites yet — tap the heart on a story to save it here.';

  @override
  String get couldNotLoadFavorites => 'Could not load favorites.';

  @override
  String get createAStory => 'Create a Story';

  @override
  String get moodLabel => 'Mood';

  @override
  String get themeLabel => 'Theme';

  @override
  String get narratorLabel => 'Narrator';

  @override
  String get ageLabel => 'Age';

  @override
  String get lengthLabel => 'Length';

  @override
  String get generateStory => 'Generate Story';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get moodCalm => 'Calm';

  @override
  String get moodAdventurous => 'Adventurous';

  @override
  String get moodWhimsical => 'Whimsical';

  @override
  String get moodUplifting => 'Uplifting';

  @override
  String get themeEnchantedForest => 'Enchanted Forest';

  @override
  String get themeOceanVoyage => 'Ocean Voyage';

  @override
  String get themeOuterSpace => 'Outer Space';

  @override
  String get themeCozyCottage => 'Cozy Cottage';

  @override
  String get themeMountainJourney => 'Mountain Journey';

  @override
  String get narratorGentleGuide => 'Gentle Guide';

  @override
  String get narratorWiseOldOwl => 'Wise Old Owl';

  @override
  String get narratorYourOwnAdventure => 'Your Own Adventure';

  @override
  String get ageToddler => 'Toddler (2-4)';

  @override
  String get ageYoungChild => 'Young Child (5-7)';

  @override
  String get ageOlderChild => 'Older Child (8-11)';

  @override
  String get ageTeenAdult => 'Teen & Adult';

  @override
  String get yourStory => 'Your Story';

  @override
  String get voiceLabel => 'Voice';

  @override
  String get generateNarration => 'Generate Narration';

  @override
  String get play => 'Play';

  @override
  String get sleepTimerTooltip => 'Sleep timer';

  @override
  String get sleepTimerTitle => 'Sleep Timer';

  @override
  String get sleepTimerOff => 'Off';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String sleepTimerRemaining(String time) {
    return 'Sleep timer · $time';
  }

  @override
  String get tryAgain => 'Try again';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileGuest => 'Guest';

  @override
  String get profileSignedIn => 'Signed in';

  @override
  String get signOut => 'Sign Out';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystemDefault => 'System Default';
}
