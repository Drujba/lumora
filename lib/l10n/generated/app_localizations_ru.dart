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
  String get onboardingSkipAll => 'Пропустить пока';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingGetStarted => 'Начать';

  @override
  String get onboardingSlide1Title => 'Погрузитесь в глубокий сон';

  @override
  String get onboardingSlide1Description =>
      'Истории на ночь от ИИ — новые истории для вас каждый вечер.';

  @override
  String get onboardingIntentQuestion =>
      'Что привело вас сюда сегодня вечером?';

  @override
  String get onboardingIntentTroubleSleeping => 'Проблемы со сном';

  @override
  String get onboardingIntentRelax => 'Хочу расслабиться';

  @override
  String get onboardingIntentLearn => 'Хочу узнать что-то новое';

  @override
  String get onboardingIntentNews => 'Люблю узнавать новости перед сном';

  @override
  String get onboardingIntentMix => 'Понемногу всего';

  @override
  String get onboardingInterestsQuestion => 'Что вам интересно?';

  @override
  String get onboardingInterestsHint =>
      'Выберите минимум 3 — их всегда можно изменить.';

  @override
  String get interestAncientGreece => 'Древняя Греция';

  @override
  String get interestRomanEmpire => 'Римская империя';

  @override
  String get interestEgyptianMythology => 'Мифология Египта';

  @override
  String get interestJapaneseCulture => 'Культура Японии';

  @override
  String get interestOceanMysteries => 'Тайны океана';

  @override
  String get interestSpaceExploration => 'Освоение космоса';

  @override
  String get interestDinosaurs => 'Динозавры';

  @override
  String get interestPsychology => 'Психология';

  @override
  String get interestNature => 'Природа';

  @override
  String get interestPhilosophy => 'Философия';

  @override
  String get interestWildlife => 'Дикая природа';

  @override
  String get interestMountains => 'Горы';

  @override
  String get interestMeditation => 'Медитация';

  @override
  String get interestMindfulness => 'Осознанность';

  @override
  String get interestTravel => 'Путешествия';

  @override
  String get interestHistory => 'История';

  @override
  String get interestAstronomy => 'Астрономия';

  @override
  String get interestScience => 'Наука';

  @override
  String get onboardingNarratorQuestion => 'Познакомьтесь с рассказчиком';

  @override
  String get onboardingNarratorHint =>
      'Нажмите на голос, чтобы услышать пример.';

  @override
  String get narratorPreviewText =>
      'Привет, сегодня вечером я буду вашим рассказчиком. Давайте найдём что-то спокойное для прослушивания.';

  @override
  String get onboardingBedtimeQuestion => 'Когда вы обычно готовитесь ко сну?';

  @override
  String get onboardingBedtimeHint =>
      'Это поможет подобрать подходящую длительность историй. Уведомлений пока нет — это только для нас.';

  @override
  String get editInterestsTitle => 'Ваши интересы';

  @override
  String topicCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count темы',
      many: '$count тем',
      few: '$count темы',
      one: '$count тема',
    );
    return '$_temp0';
  }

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
  String get profileHeadline => 'Ваша Lumora';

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

  @override
  String get navLibrary => 'Библиотека';

  @override
  String get navDiscover => 'Обзор';

  @override
  String get libraryTitle => 'Сохранённые истории';

  @override
  String storyCountPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count истории',
      many: '$count историй',
      few: '$count истории',
      one: '$count история',
    );
    return '$_temp0';
  }

  @override
  String get discoverHeadline => 'Миры, в которые можно погрузиться';

  @override
  String get collectionsSectionLabel => 'Подборки';

  @override
  String get moodsSectionLabel => 'Настроения';

  @override
  String get tonightOverline => 'Сегодня вечером';

  @override
  String get homeSubtitle => 'Найдём историю, под которую вы уснёте.';

  @override
  String get homeSearchHint => 'О чём хотите увидеть сон сегодня?';

  @override
  String get continueListening => 'Продолжить прослушивание';

  @override
  String get tonightsSuggestions => 'Предложения на вечер';

  @override
  String get recentStories => 'Недавние истории';

  @override
  String get surpriseMeTitle => 'Удиви меня';

  @override
  String get surpriseMeSubtitle => 'Подберём что-нибудь спокойное на сегодня.';

  @override
  String get surpriseMeLoading1 => 'Подбираем что-то спокойное на сегодня…';

  @override
  String get surpriseMeLoading2 => 'Пишем историю…';

  @override
  String get surpriseMeLoading3 => 'Подбираем подходящий голос…';

  @override
  String get surpriseMeError =>
      'Не получилось собрать историю на сегодня. Попробуем ещё раз?';

  @override
  String becauseYouLike(String theme) {
    return 'Раз вам нравится $theme';
  }

  @override
  String get nowPlayingOverline => 'Сейчас играет';

  @override
  String narratedBy(String voice) {
    return 'Читает: $voice';
  }

  @override
  String get playbackSpeed => 'Скорость';

  @override
  String get download => 'Скачать';

  @override
  String get downloaded => 'Скачано';

  @override
  String profileStats(String stories, String hours) {
    return '$stories · $hours';
  }

  @override
  String hoursOfStories(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа историй',
      many: '$hours часов историй',
      few: '$hours часа историй',
      one: '$hours час историй',
    );
    return '$_temp0';
  }

  @override
  String get defaultSleepTimer => 'Таймер сна по умолчанию';

  @override
  String get interests => 'Интересы';

  @override
  String get bedtimeReminder => 'Напоминание перед сном';

  @override
  String get helpAndFeedback => 'Помощь и отзывы';

  @override
  String get helpAndFeedbackBody =>
      'Вопросы или идеи для Lumora? Напишите нам в любое время.';

  @override
  String get comingSoon => 'Скоро';

  @override
  String get comingSoonBody =>
      'Эта функция пока не реализована — загляните в одно из следующих обновлений.';

  @override
  String get premiumTitle => 'Lumora Premium';

  @override
  String get premiumHeadline =>
      'Безлимитные истории, офлайн-ночи, более живые голоса.';

  @override
  String get premiumCta => 'Попробовать 7 дней бесплатно';

  @override
  String get premiumComingSoonBody =>
      'Подписки ещё не подключены — это превью того, что будет в Premium.';

  @override
  String get composeOverline => 'Создание';

  @override
  String get composeHeadline => 'О чём будет сегодняшняя история?';

  @override
  String get composeHint =>
      'Тихая прогулка по Флоренции эпохи Возрождения или жизнь далёкой звезды…';

  @override
  String get voiceFemale => 'Женский';

  @override
  String get voiceMale => 'Мужской';

  @override
  String get backgroundLabel => 'Фон';

  @override
  String get backgroundNone => 'Без фона';

  @override
  String get backgroundRain => 'Дождь';

  @override
  String get backgroundOcean => 'Океан';

  @override
  String get backgroundForest => 'Лес';

  @override
  String get backgroundFireplace => 'Камин';
}
