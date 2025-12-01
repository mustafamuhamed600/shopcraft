import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @ourProducts.
  ///
  /// In en, this message translates to:
  /// **'Our Products'**
  String get ourProducts;

  /// No description provided for @featuredProducts.
  ///
  /// In en, this message translates to:
  /// **'Featured Products'**
  String get featuredProducts;

  /// No description provided for @shopOurCollection.
  ///
  /// In en, this message translates to:
  /// **'Shop Our Collection'**
  String get shopOurCollection;

  /// No description provided for @hotOffers.
  ///
  /// In en, this message translates to:
  /// **'Hot Offers'**
  String get hotOffers;

  /// No description provided for @itemAddedToCart.
  ///
  /// In en, this message translates to:
  /// **'Item added to the cart'**
  String get itemAddedToCart;

  /// No description provided for @premiumLaptopCollection.
  ///
  /// In en, this message translates to:
  /// **'Premium Laptop Collection'**
  String get premiumLaptopCollection;

  /// No description provided for @professionalWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Professional Workspace'**
  String get professionalWorkspace;

  /// No description provided for @ambientLighting.
  ///
  /// In en, this message translates to:
  /// **'Ambient Lighting'**
  String get ambientLighting;

  /// No description provided for @macbookPro.
  ///
  /// In en, this message translates to:
  /// **'MacBook Pro 16\"'**
  String get macbookPro;

  /// No description provided for @wirelessHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Wireless Headphones'**
  String get wirelessHeadphones;

  /// No description provided for @smartWatch.
  ///
  /// In en, this message translates to:
  /// **'Smart Watch'**
  String get smartWatch;

  /// No description provided for @designerBackpack.
  ///
  /// In en, this message translates to:
  /// **'Designer Backpack'**
  String get designerBackpack;

  /// No description provided for @premiumKeyboard.
  ///
  /// In en, this message translates to:
  /// **'Premium Keyboard'**
  String get premiumKeyboard;

  /// No description provided for @wirelessMouse.
  ///
  /// In en, this message translates to:
  /// **'Wireless Mouse'**
  String get wirelessMouse;

  /// No description provided for @offer1Title.
  ///
  /// In en, this message translates to:
  /// **'50% Off Electronics'**
  String get offer1Title;

  /// No description provided for @offer1Description.
  ///
  /// In en, this message translates to:
  /// **'Limited time offer on all tech gadgets'**
  String get offer1Description;

  /// No description provided for @offer1Badge.
  ///
  /// In en, this message translates to:
  /// **'50% OFF'**
  String get offer1Badge;

  /// No description provided for @offer2Title.
  ///
  /// In en, this message translates to:
  /// **'Free Shipping Weekend'**
  String get offer2Title;

  /// No description provided for @offer2Description.
  ///
  /// In en, this message translates to:
  /// **'No delivery charges on orders above \$50'**
  String get offer2Description;

  /// No description provided for @offer2Badge.
  ///
  /// In en, this message translates to:
  /// **'FREE SHIP'**
  String get offer2Badge;

  /// No description provided for @offer3Title.
  ///
  /// In en, this message translates to:
  /// **'Buy 2 Get 1 Free'**
  String get offer3Title;

  /// No description provided for @offer3Description.
  ///
  /// In en, this message translates to:
  /// **'On selected accessories and peripherals'**
  String get offer3Description;

  /// No description provided for @offer3Badge.
  ///
  /// In en, this message translates to:
  /// **'B2G1'**
  String get offer3Badge;

  /// No description provided for @offer4Title.
  ///
  /// In en, this message translates to:
  /// **'Student Discount'**
  String get offer4Title;

  /// No description provided for @offer4Description.
  ///
  /// In en, this message translates to:
  /// **'Extra 20% off with valid student ID'**
  String get offer4Description;

  /// No description provided for @offer4Badge.
  ///
  /// In en, this message translates to:
  /// **'20% OFF'**
  String get offer4Badge;

  /// No description provided for @offer5Title.
  ///
  /// In en, this message translates to:
  /// **'Bundle Deals'**
  String get offer5Title;

  /// No description provided for @offer5Description.
  ///
  /// In en, this message translates to:
  /// **'Save more when you buy complete setups'**
  String get offer5Description;

  /// No description provided for @offer5Badge.
  ///
  /// In en, this message translates to:
  /// **'BUNDLE'**
  String get offer5Badge;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @signInToShopCraft.
  ///
  /// In en, this message translates to:
  /// **'Sign in to ShopCraft'**
  String get signInToShopCraft;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @accountSignInSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account sign-in successfully'**
  String get accountSignInSuccessfully;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @pleaseEnterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterYourEmail;

  /// No description provided for @emailMustInclude.
  ///
  /// In en, this message translates to:
  /// **'Email must include @'**
  String get emailMustInclude;

  /// No description provided for @pleaseEnterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseEnterYourPassword;

  /// No description provided for @passwordMustBeAtLeast6.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMustBeAtLeast6;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @joinShopCraftToday.
  ///
  /// In en, this message translates to:
  /// **'Join ShopCraft today'**
  String get joinShopCraftToday;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @enterYourFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterYourFullName;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @confirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get confirmYourPassword;

  /// No description provided for @accountCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully'**
  String get accountCreatedSuccessfully;

  /// No description provided for @pleaseEnterYourFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get pleaseEnterYourFullName;

  /// No description provided for @firstLetterMustBeUppercase.
  ///
  /// In en, this message translates to:
  /// **'First letter must be uppercase'**
  String get firstLetterMustBeUppercase;

  /// No description provided for @pleaseEnterAPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get pleaseEnterAPassword;

  /// No description provided for @pleaseConfirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get pleaseConfirmYourPassword;

  /// No description provided for @passwordsMustMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords must match'**
  String get passwordsMustMatch;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
