// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingGetStarted => 'Начать';

  @override
  String get onboardingSlide1Title => 'Погрузитесь в глубокий сон';

  @override
  String get onboardingSlide1Description =>
      'Истории на ночь от ИИ — новые истории для вас каждый вечер.';

  @override
  String get onboardingSlide2Title => 'Выберите свою историю';

  @override
  String get onboardingSlide2Description =>
      'Выберите настроение, тему и рассказчика — Lumora напишет историю специально для вас.';

  @override
  String get onboardingSlide3Title => 'Засыпайте под успокаивающий голос';

  @override
  String get onboardingSlide3Description =>
      'Живая озвучка в сочетании с расслабляющими звуками.';

  @override
  String get onboardingSlide4Title => 'Следите за своим отдыхом';

  @override
  String get onboardingSlide4Description =>
      'Возвращайтесь к истории снов и любимым историям в любое время.';

  @override
  String get authCreateAccountTitle => 'Создать аккаунт';

  @override
  String get authWelcomeBackTitle => 'С возвращением';

  @override
  String get authCreateAccountSubtitle =>
      'Начните засыпать под истории, созданные для вас.';

  @override
  String get authWelcomeBackSubtitle =>
      'Войдите, чтобы продолжить с того места, где остановились.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get emailValidationError => 'Введите корректный email';

  @override
  String get passwordValidationError =>
      'Пароль должен содержать не менее 6 символов';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get signIn => 'Войти';

  @override
  String get authToggleToSignIn => 'Уже есть аккаунт? Войти';

  @override
  String get authToggleToSignUp => 'Нет аккаунта? Зарегистрироваться';

  @override
  String get or => 'или';

  @override
  String get continueAsGuest => 'Продолжить как гость';

  @override
  String get greetingMorning => 'Доброе утро';

  @override
  String get greetingAfternoon => 'Добрый день';

  @override
  String get greetingEvening => 'Добрый вечер';

  @override
  String get sleepWellTonight => 'Спокойной ночи';

  @override
  String get createStoryCardTitle => 'Создать новую историю';

  @override
  String get createStoryCardSubtitle =>
      'Выберите настроение, тему и рассказчика — Lumora напишет историю специально для вас.';

  @override
  String get yourStories => 'Ваши истории';

  @override
  String get noStoriesYet => 'Историй пока нет — создайте первую выше.';

  @override
  String get couldNotLoadStories => 'Не удалось загрузить ваши истории.';

  @override
  String get navHome => 'Главная';

  @override
  String get favorites => 'Избранное';

  @override
  String get noFavoritesYet =>
      'Пока нет избранного — нажмите на сердечко у истории, чтобы сохранить её здесь.';

  @override
  String get couldNotLoadFavorites => 'Не удалось загрузить избранное.';

  @override
  String get createAStory => 'Создать историю';

  @override
  String get moodLabel => 'Настроение';

  @override
  String get themeLabel => 'Тема';

  @override
  String get narratorLabel => 'Рассказчик';

  @override
  String get ageLabel => 'Возраст';

  @override
  String get lengthLabel => 'Длительность';

  @override
  String get generateStory => 'Сгенерировать историю';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String get moodCalm => 'Спокойное';

  @override
  String get moodAdventurous => 'Приключенческое';

  @override
  String get moodWhimsical => 'Причудливое';

  @override
  String get moodUplifting => 'Воодушевляющее';

  @override
  String get themeEnchantedForest => 'Волшебный лес';

  @override
  String get themeOceanVoyage => 'Морское путешествие';

  @override
  String get themeOuterSpace => 'Космос';

  @override
  String get themeCozyCottage => 'Уютный домик';

  @override
  String get themeMountainJourney => 'Горное приключение';

  @override
  String get narratorGentleGuide => 'Добрый проводник';

  @override
  String get narratorWiseOldOwl => 'Мудрая сова';

  @override
  String get narratorYourOwnAdventure => 'Твоя история';

  @override
  String get ageToddler => 'Малыш (2-4)';

  @override
  String get ageYoungChild => 'Ребёнок (5-7)';

  @override
  String get ageOlderChild => 'Ребёнок постарше (8-11)';

  @override
  String get ageTeenAdult => 'Подросток и взрослый';

  @override
  String get yourStory => 'Ваша история';

  @override
  String get voiceLabel => 'Голос';

  @override
  String get generateNarration => 'Создать озвучку';

  @override
  String get play => 'Воспроизвести';

  @override
  String get sleepTimerTooltip => 'Таймер сна';

  @override
  String get sleepTimerTitle => 'Таймер сна';

  @override
  String get sleepTimerOff => 'Выкл';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes минут';
  }

  @override
  String sleepTimerRemaining(String time) {
    return 'Таймер сна · $time';
  }

  @override
  String get tryAgain => 'Повторить';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get profileGuest => 'Гость';

  @override
  String get profileSignedIn => 'Вы вошли';

  @override
  String get signOut => 'Выйти';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystemDefault => 'Как в системе';
}
