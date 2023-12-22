import 'app_localizations.dart';

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'My App';

  @override
  String get hello => 'Hello Wahaj!';

  @override
  String get welcome => 'Welcome to the app';

  @override
  String get changeLanguage => 'Change Language';
}
