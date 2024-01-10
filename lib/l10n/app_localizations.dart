import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'My App'**
  String get title;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello Wahaj!'**
  String get hello;

  /// No description provided for @learnForBetterFuture.
  ///
  /// In en, this message translates to:
  /// **'Learn for a better future'**
  String get learnForBetterFuture;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome !'**
  String get welcome;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signup;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @signupDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your account details below.'**
  String get signupDescription;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @discoverCreateExcellence.
  ///
  /// In en, this message translates to:
  /// **'Discover-Create-Excellence'**
  String get discoverCreateExcellence;

  /// No description provided for @wahajDescription.
  ///
  /// In en, this message translates to:
  /// **'Wahaj platform is your gateway to correct learning and overcoming the difficult and impossible.'**
  String get wahajDescription;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Example: /Muhammed Hassan Muhammed'**
  String get fullNameHint;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @mobileNumberHint.
  ///
  /// In en, this message translates to:
  /// **'+964 781 555 5555'**
  String get mobileNumberHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your Password'**
  String get passwordHint;

  /// No description provided for @isRequired.
  ///
  /// In en, this message translates to:
  /// **'is Required'**
  String get isRequired;

  /// No description provided for @approveOn.
  ///
  /// In en, this message translates to:
  /// **'I agree to the terms'**
  String get approveOn;

  /// No description provided for @serviceAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Service and Privacy Policy'**
  String get serviceAndPrivacy;

  /// No description provided for @passwordShouldHave.
  ///
  /// In en, this message translates to:
  /// **'The password must consist of:'**
  String get passwordShouldHave;

  /// No description provided for @passwordLength.
  ///
  /// In en, this message translates to:
  /// **'At least 8 letters'**
  String get passwordLength;

  /// No description provided for @passwordDigit.
  ///
  /// In en, this message translates to:
  /// **'At least one number'**
  String get passwordDigit;

  /// No description provided for @passwordCharacter.
  ///
  /// In en, this message translates to:
  /// **'One of the symbols: ^&*!@#\$%&'**
  String get passwordCharacter;

  /// No description provided for @verifyMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Verify phone number'**
  String get verifyMobileNumber;

  /// No description provided for @verifyMobileNumberSignupDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the confirmation code sent to create a new account'**
  String get verifyMobileNumberSignupDescription;

  /// No description provided for @otpCodeHadSend.
  ///
  /// In en, this message translates to:
  /// **'A code has been sent to '**
  String get otpCodeHadSend;

  /// No description provided for @resendOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Resend the code'**
  String get resendOtpCode;

  /// No description provided for @verifyOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Verify number'**
  String get verifyOtpCode;

  /// No description provided for @backToSignUp.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign Up'**
  String get backToSignUp;

  /// No description provided for @welcomeBackPleaseLogin.
  ///
  /// In en, this message translates to:
  /// **'Welcome back\n Please Log in'**
  String get welcomeBackPleaseLogin;

  /// No description provided for @inValidMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a Valid Mobile Number'**
  String get inValidMobileNumber;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget Password ? '**
  String get forgetPassword;

  /// No description provided for @notHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Not have an account ?'**
  String get notHaveAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account ?'**
  String get haveAccount;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get registerNow;

  /// No description provided for @field.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get field;

  /// No description provided for @notRegisteredMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'There is no account with this phone number'**
  String get notRegisteredMobileNumber;

  /// No description provided for @passwordIsNotCorrect.
  ///
  /// In en, this message translates to:
  /// **'Password is incorrect'**
  String get passwordIsNotCorrect;

  /// No description provided for @forgetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget Your Password'**
  String get forgetYourPassword;

  /// No description provided for @weWillSendYouOTP.
  ///
  /// In en, this message translates to:
  /// **'We will send you a secret number to create a new password'**
  String get weWillSendYouOTP;

  /// No description provided for @backToPage.
  ///
  /// In en, this message translates to:
  /// **'Back to page '**
  String get backToPage;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @verifyMobileNumberForgetPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the confirmation code sent to change the password'**
  String get verifyMobileNumberForgetPasswordDescription;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a new password'**
  String get createNewPassword;

  /// No description provided for @createNewPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'The new password must be different from the previously used passwords.'**
  String get createNewPasswordDescription;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @completeSignUpDescription.
  ///
  /// In en, this message translates to:
  /// **'Introduce yourself\nComplete this information in order to provide you with an appropriate educational experience'**
  String get completeSignUpDescription;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @emailAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Example: /info@mail.com'**
  String get emailAddressHint;

  /// No description provided for @introduceYourself.
  ///
  /// In en, this message translates to:
  /// **'Introduce yourself'**
  String get introduceYourself;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get forward;

  /// No description provided for @whichGovernorate.
  ///
  /// In en, this message translates to:
  /// **'In which governorate do you live?'**
  String get whichGovernorate;

  /// No description provided for @chooseSchool.
  ///
  /// In en, this message translates to:
  /// **'Choose your school'**
  String get chooseSchool;

  /// No description provided for @governorate.
  ///
  /// In en, this message translates to:
  /// **'Governorate'**
  String get governorate;

  /// No description provided for @governorateHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your governorate'**
  String get governorateHint;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @districtHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your district'**
  String get districtHint;

  /// No description provided for @school.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get school;

  /// No description provided for @schoolHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your school'**
  String get schoolHint;

  /// No description provided for @goToExam.
  ///
  /// In en, this message translates to:
  /// **'Go to Exam'**
  String get goToExam;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @exam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get exam;

  /// No description provided for @bag.
  ///
  /// In en, this message translates to:
  /// **'Bag'**
  String get bag;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
