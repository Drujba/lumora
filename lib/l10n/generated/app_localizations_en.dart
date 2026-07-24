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
  String get onboardingSkipAll => 'Skip for now';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get onboardingSlide1Title => 'Drift into better sleep';

  @override
  String get onboardingSlide1Description =>
      'AI-crafted bedtime stories, written fresh for you every night.';

  @override
  String get onboardingIntentQuestion => 'What brings you here tonight?';

  @override
  String get onboardingIntentTroubleSleeping => 'Trouble sleeping';

  @override
  String get onboardingIntentRelax => 'Want to relax';

  @override
  String get onboardingIntentLearn => 'Want to learn something new';

  @override
  String get onboardingIntentNews => 'Like to unwind with the day\'s news';

  @override
  String get onboardingIntentMix => 'A bit of everything';

  @override
  String get onboardingInterestsQuestion => 'What are you curious about?';

  @override
  String get onboardingInterestsHint =>
      'Pick at least 3 — you can change these anytime.';

  @override
  String get interestAncientGreece => 'Ancient Greece';

  @override
  String get interestRomanEmpire => 'Roman Empire';

  @override
  String get interestEgyptianMythology => 'Egyptian Mythology';

  @override
  String get interestJapaneseCulture => 'Japanese Culture';

  @override
  String get interestOceanMysteries => 'Ocean Mysteries';

  @override
  String get interestSpaceExploration => 'Space Exploration';

  @override
  String get interestDinosaurs => 'Dinosaurs';

  @override
  String get interestPsychology => 'Psychology';

  @override
  String get interestNature => 'Nature';

  @override
  String get interestPhilosophy => 'Philosophy';

  @override
  String get interestWildlife => 'Wildlife';

  @override
  String get interestMountains => 'Mountains';

  @override
  String get interestMeditation => 'Meditation';

  @override
  String get interestMindfulness => 'Mindfulness';

  @override
  String get interestTravel => 'Travel';

  @override
  String get interestHistory => 'History';

  @override
  String get interestAstronomy => 'Astronomy';

  @override
  String get interestScience => 'Science';

  @override
  String get onboardingNarratorQuestion => 'Meet your narrator';

  @override
  String get onboardingNarratorHint => 'Tap a voice to hear a short preview.';

  @override
  String get narratorPreviewText =>
      'Hi, I\'ll be your narrator tonight. Let\'s find something calm to listen to.';

  @override
  String get onboardingBedtimeQuestion => 'When do you usually wind down?';

  @override
  String get onboardingBedtimeHint =>
      'We\'ll use this to suggest the right story length. No notifications yet — just for us to know.';

  @override
  String get editInterestsTitle => 'Your Interests';

  @override
  String topicCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topics',
      one: '$count topic',
    );
    return '$_temp0';
  }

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
  String get profileHeadline => 'Your Lumora';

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

  @override
  String get navLibrary => 'Library';

  @override
  String get navDiscover => 'Discover';

  @override
  String get libraryTitle => 'Saved Stories';

  @override
  String storyCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stories',
      one: '$count story',
    );
    return '$_temp0';
  }

  @override
  String get discoverHeadline => 'Worlds to fall into';

  @override
  String get collectionsSectionLabel => 'Collections';

  @override
  String get moodsSectionLabel => 'Moods';

  @override
  String get tonightOverline => 'Tonight';

  @override
  String get homeSubtitle => 'Let\'s find a story to drift off to.';

  @override
  String get homeSearchHint => 'What would you like to dream about tonight?';

  @override
  String get continueListening => 'Continue Listening';

  @override
  String get tonightsSuggestions => 'Tonight\'s Suggestions';

  @override
  String get recentStories => 'Recent Stories';

  @override
  String get surpriseMeTitle => 'Surprise Me';

  @override
  String get surpriseMeSubtitle => 'We\'ll pick something calming for tonight.';

  @override
  String get surpriseMeLoading1 => 'Choosing something calm for tonight…';

  @override
  String get surpriseMeLoading2 => 'Writing your story…';

  @override
  String get surpriseMeLoading3 => 'Finding the right voice…';

  @override
  String get surpriseMeError =>
      'Couldn\'t put together tonight\'s story. Mind trying again?';

  @override
  String becauseYouLike(String theme) {
    return 'Because you like $theme';
  }

  @override
  String get nowPlayingOverline => 'Now Playing';

  @override
  String narratedBy(String voice) {
    return 'Narrated by $voice';
  }

  @override
  String get playbackSpeed => 'Speed';

  @override
  String get download => 'Download';

  @override
  String get downloaded => 'Downloaded';

  @override
  String profileStats(String stories, String hours) {
    return '$stories · $hours';
  }

  @override
  String hoursOfStories(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours of stories',
      one: '$hours hour of stories',
    );
    return '$_temp0';
  }

  @override
  String get defaultSleepTimer => 'Default sleep timer';

  @override
  String get interests => 'Interests';

  @override
  String get bedtimeReminder => 'Bedtime reminder';

  @override
  String get helpAndFeedback => 'Help & feedback';

  @override
  String get helpAndFeedbackBody =>
      'Questions or ideas for Lumora? Reach us anytime.';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get comingSoonBody =>
      'This isn\'t wired up yet — check back in a future update.';

  @override
  String get premiumTitle => 'Lumora Premium';

  @override
  String get premiumHeadline =>
      'Unlimited stories, offline nights, richer voices.';

  @override
  String get premiumCta => 'Try free for 7 days';

  @override
  String get premiumComingSoonBody =>
      'Subscriptions aren\'t set up yet — this is a preview of what Premium will offer.';

  @override
  String get composeOverline => 'Compose';

  @override
  String get composeHeadline => 'What should tonight\'s story be about?';

  @override
  String get composeHint =>
      'A quiet walk through Renaissance Florence, or the life of a distant star…';

  @override
  String get voiceFemale => 'Female';

  @override
  String get voiceMale => 'Male';

  @override
  String get backgroundLabel => 'Background';

  @override
  String get backgroundNone => 'None';

  @override
  String get backgroundRain => 'Rain';

  @override
  String get backgroundOcean => 'Ocean';

  @override
  String get backgroundForest => 'Forest';

  @override
  String get backgroundFireplace => 'Fireplace';
}
