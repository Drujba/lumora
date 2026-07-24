import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingSkipAll.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get onboardingSkipAll;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Drift into better sleep'**
  String get onboardingSlide1Title;

  /// No description provided for @onboardingSlide1Description.
  ///
  /// In en, this message translates to:
  /// **'AI-crafted bedtime stories, written fresh for you every night.'**
  String get onboardingSlide1Description;

  /// No description provided for @onboardingIntentQuestion.
  ///
  /// In en, this message translates to:
  /// **'What brings you here tonight?'**
  String get onboardingIntentQuestion;

  /// No description provided for @onboardingIntentTroubleSleeping.
  ///
  /// In en, this message translates to:
  /// **'Trouble sleeping'**
  String get onboardingIntentTroubleSleeping;

  /// No description provided for @onboardingIntentRelax.
  ///
  /// In en, this message translates to:
  /// **'Want to relax'**
  String get onboardingIntentRelax;

  /// No description provided for @onboardingIntentLearn.
  ///
  /// In en, this message translates to:
  /// **'Want to learn something new'**
  String get onboardingIntentLearn;

  /// No description provided for @onboardingIntentNews.
  ///
  /// In en, this message translates to:
  /// **'Like to unwind with the day\'s news'**
  String get onboardingIntentNews;

  /// No description provided for @onboardingIntentMix.
  ///
  /// In en, this message translates to:
  /// **'A bit of everything'**
  String get onboardingIntentMix;

  /// No description provided for @onboardingInterestsQuestion.
  ///
  /// In en, this message translates to:
  /// **'What are you curious about?'**
  String get onboardingInterestsQuestion;

  /// No description provided for @onboardingInterestsHint.
  ///
  /// In en, this message translates to:
  /// **'Pick at least 3 — you can change these anytime.'**
  String get onboardingInterestsHint;

  /// No description provided for @interestAncientGreece.
  ///
  /// In en, this message translates to:
  /// **'Ancient Greece'**
  String get interestAncientGreece;

  /// No description provided for @interestRomanEmpire.
  ///
  /// In en, this message translates to:
  /// **'Roman Empire'**
  String get interestRomanEmpire;

  /// No description provided for @interestEgyptianMythology.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Mythology'**
  String get interestEgyptianMythology;

  /// No description provided for @interestJapaneseCulture.
  ///
  /// In en, this message translates to:
  /// **'Japanese Culture'**
  String get interestJapaneseCulture;

  /// No description provided for @interestOceanMysteries.
  ///
  /// In en, this message translates to:
  /// **'Ocean Mysteries'**
  String get interestOceanMysteries;

  /// No description provided for @interestSpaceExploration.
  ///
  /// In en, this message translates to:
  /// **'Space Exploration'**
  String get interestSpaceExploration;

  /// No description provided for @interestDinosaurs.
  ///
  /// In en, this message translates to:
  /// **'Dinosaurs'**
  String get interestDinosaurs;

  /// No description provided for @interestPsychology.
  ///
  /// In en, this message translates to:
  /// **'Psychology'**
  String get interestPsychology;

  /// No description provided for @interestNature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get interestNature;

  /// No description provided for @interestPhilosophy.
  ///
  /// In en, this message translates to:
  /// **'Philosophy'**
  String get interestPhilosophy;

  /// No description provided for @interestWildlife.
  ///
  /// In en, this message translates to:
  /// **'Wildlife'**
  String get interestWildlife;

  /// No description provided for @interestMountains.
  ///
  /// In en, this message translates to:
  /// **'Mountains'**
  String get interestMountains;

  /// No description provided for @interestMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get interestMeditation;

  /// No description provided for @interestMindfulness.
  ///
  /// In en, this message translates to:
  /// **'Mindfulness'**
  String get interestMindfulness;

  /// No description provided for @interestTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get interestTravel;

  /// No description provided for @interestHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get interestHistory;

  /// No description provided for @interestAstronomy.
  ///
  /// In en, this message translates to:
  /// **'Astronomy'**
  String get interestAstronomy;

  /// No description provided for @interestScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get interestScience;

  /// No description provided for @onboardingNarratorQuestion.
  ///
  /// In en, this message translates to:
  /// **'Meet your narrator'**
  String get onboardingNarratorQuestion;

  /// No description provided for @onboardingNarratorHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a voice to hear a short preview.'**
  String get onboardingNarratorHint;

  /// No description provided for @narratorPreviewText.
  ///
  /// In en, this message translates to:
  /// **'Hi, I\'ll be your narrator tonight. Let\'s find something calm to listen to.'**
  String get narratorPreviewText;

  /// No description provided for @onboardingBedtimeQuestion.
  ///
  /// In en, this message translates to:
  /// **'When do you usually wind down?'**
  String get onboardingBedtimeQuestion;

  /// No description provided for @onboardingBedtimeHint.
  ///
  /// In en, this message translates to:
  /// **'We\'ll use this to suggest the right story length. No notifications yet — just for us to know.'**
  String get onboardingBedtimeHint;

  /// No description provided for @editInterestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Interests'**
  String get editInterestsTitle;

  /// No description provided for @topicCountPlural.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} topic} other{{count} topics}}'**
  String topicCountPlural(int count);

  /// No description provided for @authCreateAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get authCreateAccountTitle;

  /// No description provided for @authWelcomeBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcomeBackTitle;

  /// No description provided for @authCreateAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start drifting off to stories made for you.'**
  String get authCreateAccountSubtitle;

  /// No description provided for @authWelcomeBackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to pick up where you left off.'**
  String get authWelcomeBackSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @emailValidationError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailValidationError;

  /// No description provided for @passwordValidationError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordValidationError;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @authToggleToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign In'**
  String get authToggleToSignIn;

  /// No description provided for @authToggleToSignUp.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign Up'**
  String get authToggleToSignUp;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get continueAsGuest;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @sleepWellTonight.
  ///
  /// In en, this message translates to:
  /// **'Sleep well tonight'**
  String get sleepWellTonight;

  /// No description provided for @createStoryCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new story'**
  String get createStoryCardTitle;

  /// No description provided for @createStoryCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a mood, a theme, a narrator — Lumora will write it just for you.'**
  String get createStoryCardSubtitle;

  /// No description provided for @yourStories.
  ///
  /// In en, this message translates to:
  /// **'Your Stories'**
  String get yourStories;

  /// No description provided for @noStoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No stories yet — create your first one above.'**
  String get noStoriesYet;

  /// No description provided for @couldNotLoadStories.
  ///
  /// In en, this message translates to:
  /// **'Could not load your stories.'**
  String get couldNotLoadStories;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @noFavoritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet — tap the heart on a story to save it here.'**
  String get noFavoritesYet;

  /// No description provided for @couldNotLoadFavorites.
  ///
  /// In en, this message translates to:
  /// **'Could not load favorites.'**
  String get couldNotLoadFavorites;

  /// No description provided for @createAStory.
  ///
  /// In en, this message translates to:
  /// **'Create a Story'**
  String get createAStory;

  /// No description provided for @moodLabel.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get moodLabel;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @narratorLabel.
  ///
  /// In en, this message translates to:
  /// **'Narrator'**
  String get narratorLabel;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get ageLabel;

  /// No description provided for @lengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get lengthLabel;

  /// No description provided for @generateStory.
  ///
  /// In en, this message translates to:
  /// **'Generate Story'**
  String get generateStory;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @moodCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get moodCalm;

  /// No description provided for @moodAdventurous.
  ///
  /// In en, this message translates to:
  /// **'Adventurous'**
  String get moodAdventurous;

  /// No description provided for @moodWhimsical.
  ///
  /// In en, this message translates to:
  /// **'Whimsical'**
  String get moodWhimsical;

  /// No description provided for @moodUplifting.
  ///
  /// In en, this message translates to:
  /// **'Uplifting'**
  String get moodUplifting;

  /// No description provided for @themeEnchantedForest.
  ///
  /// In en, this message translates to:
  /// **'Enchanted Forest'**
  String get themeEnchantedForest;

  /// No description provided for @themeOceanVoyage.
  ///
  /// In en, this message translates to:
  /// **'Ocean Voyage'**
  String get themeOceanVoyage;

  /// No description provided for @themeOuterSpace.
  ///
  /// In en, this message translates to:
  /// **'Outer Space'**
  String get themeOuterSpace;

  /// No description provided for @themeCozyCottage.
  ///
  /// In en, this message translates to:
  /// **'Cozy Cottage'**
  String get themeCozyCottage;

  /// No description provided for @themeMountainJourney.
  ///
  /// In en, this message translates to:
  /// **'Mountain Journey'**
  String get themeMountainJourney;

  /// No description provided for @narratorGentleGuide.
  ///
  /// In en, this message translates to:
  /// **'Gentle Guide'**
  String get narratorGentleGuide;

  /// No description provided for @narratorWiseOldOwl.
  ///
  /// In en, this message translates to:
  /// **'Wise Old Owl'**
  String get narratorWiseOldOwl;

  /// No description provided for @narratorYourOwnAdventure.
  ///
  /// In en, this message translates to:
  /// **'Your Own Adventure'**
  String get narratorYourOwnAdventure;

  /// No description provided for @ageToddler.
  ///
  /// In en, this message translates to:
  /// **'Toddler (2-4)'**
  String get ageToddler;

  /// No description provided for @ageYoungChild.
  ///
  /// In en, this message translates to:
  /// **'Young Child (5-7)'**
  String get ageYoungChild;

  /// No description provided for @ageOlderChild.
  ///
  /// In en, this message translates to:
  /// **'Older Child (8-11)'**
  String get ageOlderChild;

  /// No description provided for @ageTeenAdult.
  ///
  /// In en, this message translates to:
  /// **'Teen & Adult'**
  String get ageTeenAdult;

  /// No description provided for @yourStory.
  ///
  /// In en, this message translates to:
  /// **'Your Story'**
  String get yourStory;

  /// No description provided for @voiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get voiceLabel;

  /// No description provided for @generateNarration.
  ///
  /// In en, this message translates to:
  /// **'Generate Narration'**
  String get generateNarration;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @sleepTimerTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get sleepTimerTooltip;

  /// No description provided for @sleepTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get sleepTimerTitle;

  /// No description provided for @sleepTimerOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get sleepTimerOff;

  /// No description provided for @sleepTimerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String sleepTimerMinutes(int minutes);

  /// No description provided for @sleepTimerRemaining.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer · {time}'**
  String sleepTimerRemaining(String time);

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your Lumora'**
  String get profileHeadline;

  /// No description provided for @profileGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get profileGuest;

  /// No description provided for @profileSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get profileSignedIn;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get settingsLanguageSystemDefault;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @navDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get navDiscover;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Stories'**
  String get libraryTitle;

  /// No description provided for @storyCountPlural.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} story} other{{count} stories}}'**
  String storyCountPlural(int count);

  /// No description provided for @discoverHeadline.
  ///
  /// In en, this message translates to:
  /// **'Worlds to fall into'**
  String get discoverHeadline;

  /// No description provided for @collectionsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get collectionsSectionLabel;

  /// No description provided for @moodsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Moods'**
  String get moodsSectionLabel;

  /// No description provided for @tonightOverline.
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get tonightOverline;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s find a story to drift off to.'**
  String get homeSubtitle;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'What would you like to dream about tonight?'**
  String get homeSearchHint;

  /// No description provided for @continueListening.
  ///
  /// In en, this message translates to:
  /// **'Continue Listening'**
  String get continueListening;

  /// No description provided for @tonightsSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Tonight\'s Suggestions'**
  String get tonightsSuggestions;

  /// No description provided for @recentStories.
  ///
  /// In en, this message translates to:
  /// **'Recent Stories'**
  String get recentStories;

  /// No description provided for @surpriseMeTitle.
  ///
  /// In en, this message translates to:
  /// **'Surprise Me'**
  String get surpriseMeTitle;

  /// No description provided for @surpriseMeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll pick something calming for tonight.'**
  String get surpriseMeSubtitle;

  /// No description provided for @surpriseMeLoading1.
  ///
  /// In en, this message translates to:
  /// **'Choosing something calm for tonight…'**
  String get surpriseMeLoading1;

  /// No description provided for @surpriseMeLoading2.
  ///
  /// In en, this message translates to:
  /// **'Writing your story…'**
  String get surpriseMeLoading2;

  /// No description provided for @surpriseMeLoading3.
  ///
  /// In en, this message translates to:
  /// **'Finding the right voice…'**
  String get surpriseMeLoading3;

  /// No description provided for @surpriseMeError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t put together tonight\'s story. Mind trying again?'**
  String get surpriseMeError;

  /// No description provided for @becauseYouLike.
  ///
  /// In en, this message translates to:
  /// **'Because you like {theme}'**
  String becauseYouLike(String theme);

  /// No description provided for @nowPlayingOverline.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlayingOverline;

  /// No description provided for @narratedBy.
  ///
  /// In en, this message translates to:
  /// **'Narrated by {voice}'**
  String narratedBy(String voice);

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get playbackSpeed;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @profileStats.
  ///
  /// In en, this message translates to:
  /// **'{stories} · {hours}'**
  String profileStats(String stories, String hours);

  /// No description provided for @hoursOfStories.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, one{{hours} hour of stories} other{{hours} hours of stories}}'**
  String hoursOfStories(int hours);

  /// No description provided for @defaultSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Default sleep timer'**
  String get defaultSleepTimer;

  /// No description provided for @interests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get interests;

  /// No description provided for @bedtimeReminder.
  ///
  /// In en, this message translates to:
  /// **'Bedtime reminder'**
  String get bedtimeReminder;

  /// No description provided for @helpAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help & feedback'**
  String get helpAndFeedback;

  /// No description provided for @helpAndFeedbackBody.
  ///
  /// In en, this message translates to:
  /// **'Questions or ideas for Lumora? Reach us anytime.'**
  String get helpAndFeedbackBody;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @comingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t wired up yet — check back in a future update.'**
  String get comingSoonBody;

  /// No description provided for @premiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Lumora Premium'**
  String get premiumTitle;

  /// No description provided for @premiumHeadline.
  ///
  /// In en, this message translates to:
  /// **'Unlimited stories, offline nights, richer voices.'**
  String get premiumHeadline;

  /// No description provided for @premiumCta.
  ///
  /// In en, this message translates to:
  /// **'Try free for 7 days'**
  String get premiumCta;

  /// No description provided for @premiumComingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions aren\'t set up yet — this is a preview of what Premium will offer.'**
  String get premiumComingSoonBody;

  /// No description provided for @composeOverline.
  ///
  /// In en, this message translates to:
  /// **'Compose'**
  String get composeOverline;

  /// No description provided for @composeHeadline.
  ///
  /// In en, this message translates to:
  /// **'What should tonight\'s story be about?'**
  String get composeHeadline;

  /// No description provided for @composeHint.
  ///
  /// In en, this message translates to:
  /// **'A quiet walk through Renaissance Florence, or the life of a distant star…'**
  String get composeHint;

  /// No description provided for @voiceFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get voiceFemale;

  /// No description provided for @voiceMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get voiceMale;

  /// No description provided for @backgroundLabel.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get backgroundLabel;

  /// No description provided for @backgroundNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get backgroundNone;

  /// No description provided for @backgroundRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get backgroundRain;

  /// No description provided for @backgroundOcean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get backgroundOcean;

  /// No description provided for @backgroundForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get backgroundForest;

  /// No description provided for @backgroundFireplace.
  ///
  /// In en, this message translates to:
  /// **'Fireplace'**
  String get backgroundFireplace;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
