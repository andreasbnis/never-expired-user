import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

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
    Locale('en'),
    Locale('id')
  ];

  /// No description provided for @onboardingItemFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'Note the expiration date of your products'**
  String get onboardingItemFirstTitle;

  /// No description provided for @onboardingItemFirstDescription.
  ///
  /// In en, this message translates to:
  /// **'You can note the expiration date of your products and get notifications when they expire.'**
  String get onboardingItemFirstDescription;

  /// No description provided for @onboardingItemSecondTitle.
  ///
  /// In en, this message translates to:
  /// **'Group your products easily'**
  String get onboardingItemSecondTitle;

  /// No description provided for @onboardingItemSecondDescription.
  ///
  /// In en, this message translates to:
  /// **'You can group your products by category and easily access them.'**
  String get onboardingItemSecondDescription;

  /// No description provided for @onboardingItemThirdTitle.
  ///
  /// In en, this message translates to:
  /// **'Get expired notifications'**
  String get onboardingItemThirdTitle;

  /// No description provided for @onboardingItemThirdDescription.
  ///
  /// In en, this message translates to:
  /// **'You can get notifications when your products expire.'**
  String get onboardingItemThirdDescription;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @iHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'I have an acount'**
  String get iHaveAnAccount;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @namePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get namePlaceholder;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get emailPlaceholder;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordPlaceholder;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get confirmPasswordPlaceholder;

  /// No description provided for @bySigningUp.
  ///
  /// In en, this message translates to:
  /// **'By signing up'**
  String get bySigningUp;

  /// No description provided for @youAgreeToThe.
  ///
  /// In en, this message translates to:
  /// **'you agree to the'**
  String get youAgreeToThe;

  /// No description provided for @agreeAndSignUp.
  ///
  /// In en, this message translates to:
  /// **'Agree and Sign Up'**
  String get agreeAndSignUp;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Cannot be empty'**
  String get cannotBeEmpty;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// No description provided for @passwordsMustBe6Characters.
  ///
  /// In en, this message translates to:
  /// **'Passwords must be at least 6 characters'**
  String get passwordsMustBe6Characters;

  /// No description provided for @passwordMustContainLetter.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one letter'**
  String get passwordMustContainLetter;

  /// No description provided for @passwordMustContainNumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one number'**
  String get passwordMustContainNumber;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @signUpSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sign up success'**
  String get signUpSuccess;

  /// No description provided for @signUpError.
  ///
  /// In en, this message translates to:
  /// **'Sign up failed'**
  String get signUpError;

  /// No description provided for @checkEmailConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Check your email for confirmation'**
  String get checkEmailConfirmation;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @canNotSignIn.
  ///
  /// In en, this message translates to:
  /// **'Can\'t sign in'**
  String get canNotSignIn;

  /// No description provided for @iDontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'I don\'t have an account'**
  String get iDontHaveAnAccount;

  /// No description provided for @signInSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sign in success'**
  String get signInSuccess;

  /// No description provided for @signInError.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed'**
  String get signInError;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @sendResetPasswordEmail.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Email'**
  String get sendResetPasswordEmail;

  /// No description provided for @resetPasswordLinkSentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Reset password link sent successfully'**
  String get resetPasswordLinkSentSuccess;

  /// No description provided for @resetPasswordLinkSentError.
  ///
  /// In en, this message translates to:
  /// **'Reset password link sent failed'**
  String get resetPasswordLinkSentError;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @changePasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Change password success'**
  String get changePasswordSuccess;

  /// No description provided for @changePasswordError.
  ///
  /// In en, this message translates to:
  /// **'Change password failed'**
  String get changePasswordError;

  /// No description provided for @dataNotFound.
  ///
  /// In en, this message translates to:
  /// **'Data not found'**
  String get dataNotFound;

  /// No description provided for @ifDataExistWillShowHere.
  ///
  /// In en, this message translates to:
  /// **'If data exists will show here'**
  String get ifDataExistWillShowHere;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @pleaseTryAgainLater.
  ///
  /// In en, this message translates to:
  /// **'Please try again later'**
  String get pleaseTryAgainLater;

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'{productName} not found'**
  String productNotFound(String productName);

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get notFound;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @checkingProduct.
  ///
  /// In en, this message translates to:
  /// **'Checking Product'**
  String get checkingProduct;

  /// No description provided for @scanProduct.
  ///
  /// In en, this message translates to:
  /// **'Scan Product'**
  String get scanProduct;

  /// No description provided for @addNewProduct.
  ///
  /// In en, this message translates to:
  /// **'Add new product'**
  String get addNewProduct;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get addProduct;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @quantityAndExpirationDate.
  ///
  /// In en, this message translates to:
  /// **'Quantity and Expiration Date'**
  String get quantityAndExpirationDate;

  /// No description provided for @reviewAndConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Review and Confirmation'**
  String get reviewAndConfirmation;

  /// No description provided for @saveData.
  ///
  /// In en, this message translates to:
  /// **'Save data'**
  String get saveData;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @areYouSureWantSave.
  ///
  /// In en, this message translates to:
  /// **'Are you sure want save this {item}'**
  String areYouSureWantSave(String item);

  /// No description provided for @makeSureDataIsCorrect.
  ///
  /// In en, this message translates to:
  /// **'Make sure your data is correct'**
  String get makeSureDataIsCorrect;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @areYouSureWantBack.
  ///
  /// In en, this message translates to:
  /// **'Are you sure want close this page'**
  String get areYouSureWantBack;

  /// No description provided for @allYourFilledDataWillBeLose.
  ///
  /// In en, this message translates to:
  /// **'All your filled data will be lose'**
  String get allYourFilledDataWillBeLose;

  /// No description provided for @successSubmitNewProduct.
  ///
  /// In en, this message translates to:
  /// **'Successfully submit new product'**
  String get successSubmitNewProduct;

  /// No description provided for @weWillReviewYourProduct.
  ///
  /// In en, this message translates to:
  /// **'We will review the products you submit soon'**
  String get weWillReviewYourProduct;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed {item}'**
  String failed(String item);

  /// No description provided for @submitProduct.
  ///
  /// In en, this message translates to:
  /// **'submit product'**
  String get submitProduct;

  /// No description provided for @frontPhoto.
  ///
  /// In en, this message translates to:
  /// **'Front Photo'**
  String get frontPhoto;

  /// No description provided for @backPhoto.
  ///
  /// In en, this message translates to:
  /// **'Back Photo'**
  String get backPhoto;

  /// No description provided for @photosRequired.
  ///
  /// In en, this message translates to:
  /// **'Front and back photos are required'**
  String get photosRequired;

  /// No description provided for @adminAccountBlocked.
  ///
  /// In en, this message translates to:
  /// **'Admin accounts can only be used in the web admin panel. Please register a different email to use the app.'**
  String get adminAccountBlocked;

  /// No description provided for @notifApprovedTitle.
  ///
  /// In en, this message translates to:
  /// **'Product approved'**
  String get notifApprovedTitle;

  /// No description provided for @notifApprovedPrefix.
  ///
  /// In en, this message translates to:
  /// **'Your product'**
  String get notifApprovedPrefix;

  /// No description provided for @notifApprovedSuffix.
  ///
  /// In en, this message translates to:
  /// **'has been approved and added to the catalog.'**
  String get notifApprovedSuffix;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'Your account, all items, stock history, documents, locations and notifications will be permanently deleted. This cannot be undone. Type HAPUS to confirm.'**
  String get deleteAccountDesc;

  /// No description provided for @deleteAccountDone.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted'**
  String get deleteAccountDone;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @sponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get sponsored;

  /// No description provided for @recallBannerText.
  ///
  /// In en, this message translates to:
  /// **'recalled (withdrawn from the market) — tap for details'**
  String get recallBannerText;

  /// No description provided for @recallTitle.
  ///
  /// In en, this message translates to:
  /// **'PRODUCT RECALL'**
  String get recallTitle;

  /// No description provided for @recallAdvice.
  ///
  /// In en, this message translates to:
  /// **'Do not consume, use, or sell this batch. Follow the instructions from the manufacturer/BPOM.'**
  String get recallAdvice;

  /// No description provided for @recallSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get recallSource;

  /// No description provided for @recallRecordAnyway.
  ///
  /// In en, this message translates to:
  /// **'Record anyway'**
  String get recallRecordAnyway;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @regionCaption.
  ///
  /// In en, this message translates to:
  /// **'Your district, used only for anonymous statistics per area.'**
  String get regionCaption;

  /// No description provided for @regionDetect.
  ///
  /// In en, this message translates to:
  /// **'Detect automatically (GPS)'**
  String get regionDetect;

  /// No description provided for @regionManualTitle.
  ///
  /// In en, this message translates to:
  /// **'Or fill in manually'**
  String get regionManualTitle;

  /// No description provided for @regionDistrict.
  ///
  /// In en, this message translates to:
  /// **'District (kecamatan)'**
  String get regionDistrict;

  /// No description provided for @regionCity.
  ///
  /// In en, this message translates to:
  /// **'City / regency'**
  String get regionCity;

  /// No description provided for @regionProvince.
  ///
  /// In en, this message translates to:
  /// **'Province'**
  String get regionProvince;

  /// No description provided for @regionSaved.
  ///
  /// In en, this message translates to:
  /// **'Region saved.'**
  String get regionSaved;

  /// No description provided for @regionPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied. Allow it in app settings, or fill in manually.'**
  String get regionPermissionDenied;

  /// No description provided for @regionServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off. Turn it on, then try again.'**
  String get regionServiceOff;

  /// No description provided for @regionDetectFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not detect your region. Fill it in manually.'**
  String get regionDetectFailed;

  /// No description provided for @regionFillCityDistrict.
  ///
  /// In en, this message translates to:
  /// **'Select province, city and district.'**
  String get regionFillCityDistrict;

  /// No description provided for @regionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Only the area name is stored, never your exact location.'**
  String get regionPrivacy;

  /// No description provided for @regionPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Set your region?'**
  String get regionPromptTitle;

  /// No description provided for @regionPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Never Expired uses your district for anonymous statistics per area. Only the area name is stored, never your exact location. You can change it anytime in Settings > Region.'**
  String get regionPromptBody;

  /// No description provided for @regionSetLater.
  ///
  /// In en, this message translates to:
  /// **'Region not set. You can set it later in Settings > Region.'**
  String get regionSetLater;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @userGuideOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the user guide.'**
  String get userGuideOpenFailed;

  /// No description provided for @userGuide.
  ///
  /// In en, this message translates to:
  /// **'User guide'**
  String get userGuide;

  /// No description provided for @umkmLegalTitle.
  ///
  /// In en, this message translates to:
  /// **'Product legality (MSME)'**
  String get umkmLegalTitle;

  /// No description provided for @umkmLegalHint.
  ///
  /// In en, this message translates to:
  /// **'Helps the admin verify MSME products. Fill in according to the packaging.'**
  String get umkmLegalHint;

  /// No description provided for @permitType.
  ///
  /// In en, this message translates to:
  /// **'Distribution permit'**
  String get permitType;

  /// No description provided for @selectPermitType.
  ///
  /// In en, this message translates to:
  /// **'Select permit type'**
  String get selectPermitType;

  /// No description provided for @permitNone.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get permitNone;

  /// No description provided for @permitOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get permitOther;

  /// No description provided for @permitNumber.
  ///
  /// In en, this message translates to:
  /// **'Permit number'**
  String get permitNumber;

  /// No description provided for @inputPermitNumber.
  ///
  /// In en, this message translates to:
  /// **'e.g. P-IRT 2063201010123-26'**
  String get inputPermitNumber;

  /// No description provided for @selfMadeStatement.
  ///
  /// In en, this message translates to:
  /// **'I declare this product is made by my own business.'**
  String get selfMadeStatement;

  /// No description provided for @selfMadeRequired.
  ///
  /// In en, this message translates to:
  /// **'Required for products with a temporary barcode.'**
  String get selfMadeRequired;

  /// No description provided for @emailReminder.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder email'**
  String get emailReminder;

  /// No description provided for @emailReminderCaption.
  ///
  /// In en, this message translates to:
  /// **'One summary email at 07:00 when items or documents reach a reminder point.'**
  String get emailReminderCaption;

  /// No description provided for @moveLocation.
  ///
  /// In en, this message translates to:
  /// **'Move location'**
  String get moveLocation;

  /// No description provided for @moveToLocation.
  ///
  /// In en, this message translates to:
  /// **'Move to which location?'**
  String get moveToLocation;

  /// No description provided for @noOtherLocation.
  ///
  /// In en, this message translates to:
  /// **'No other location yet. Add one in Settings > Locations.'**
  String get noOtherLocation;

  /// No description provided for @movedToLocation.
  ///
  /// In en, this message translates to:
  /// **'Moved to'**
  String get movedToLocation;

  /// No description provided for @moveAllItemsHere.
  ///
  /// In en, this message translates to:
  /// **'Move all items in this location to…'**
  String get moveAllItemsHere;

  /// No description provided for @movementMove.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get movementMove;

  /// No description provided for @enterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get enterPin;

  /// No description provided for @createPin.
  ///
  /// In en, this message translates to:
  /// **'Create a 6-digit PIN'**
  String get createPin;

  /// No description provided for @confirmPin.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your PIN'**
  String get confirmPin;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match, try again'**
  String get pinMismatch;

  /// No description provided for @wrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN, attempts left'**
  String get wrongPin;

  /// No description provided for @forgotPin.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN? Log out'**
  String get forgotPin;

  /// No description provided for @accountSecurity.
  ///
  /// In en, this message translates to:
  /// **'Account & security'**
  String get accountSecurity;

  /// No description provided for @appPin.
  ///
  /// In en, this message translates to:
  /// **'App PIN'**
  String get appPin;

  /// No description provided for @appPinCaption.
  ///
  /// In en, this message translates to:
  /// **'Asked every time the app is opened or left for more than 1 minute. Stored only on this phone.'**
  String get appPinCaption;

  /// No description provided for @changePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// No description provided for @activeDevice.
  ///
  /// In en, this message translates to:
  /// **'Active device: this phone'**
  String get activeDevice;

  /// No description provided for @activeDeviceCaption.
  ///
  /// In en, this message translates to:
  /// **'An account can be used on one device at a time. Logging in on another phone logs this one out.'**
  String get activeDeviceCaption;

  /// No description provided for @tempBarcodeUsed.
  ///
  /// In en, this message translates to:
  /// **'Already used for'**
  String get tempBarcodeUsed;

  /// No description provided for @tempBarcode.
  ///
  /// In en, this message translates to:
  /// **'Temporary barcode'**
  String get tempBarcode;

  /// No description provided for @tempBarcodeInfo.
  ///
  /// In en, this message translates to:
  /// **'For your own products without an official barcode. Codes start with 2 (GS1 range for limited circulation), so they never clash with official barcodes. Print the label, then register the product so it can be scanned.'**
  String get tempBarcodeInfo;

  /// No description provided for @noTempBarcode.
  ///
  /// In en, this message translates to:
  /// **'No temporary barcodes yet'**
  String get noTempBarcode;

  /// No description provided for @createTempBarcode.
  ///
  /// In en, this message translates to:
  /// **'Create new barcode'**
  String get createTempBarcode;

  /// No description provided for @shareOrPrint.
  ///
  /// In en, this message translates to:
  /// **'Share / Print'**
  String get shareOrPrint;

  /// No description provided for @registerProduct.
  ///
  /// In en, this message translates to:
  /// **'Register product'**
  String get registerProduct;

  /// No description provided for @tempBarcodeCaption.
  ///
  /// In en, this message translates to:
  /// **'For products without an official barcode'**
  String get tempBarcodeCaption;

  /// No description provided for @purchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Purchase price per unit (optional)'**
  String get purchasePrice;

  /// No description provided for @purchasePriceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 15000'**
  String get purchasePriceHint;

  /// No description provided for @stockValue.
  ///
  /// In en, this message translates to:
  /// **'Stock value'**
  String get stockValue;

  /// No description provided for @riskValue.
  ///
  /// In en, this message translates to:
  /// **'Value at risk'**
  String get riskValue;

  /// No description provided for @riskValueCaption.
  ///
  /// In en, this message translates to:
  /// **'Expired or ≤30 days'**
  String get riskValueCaption;

  /// No description provided for @stockValueCaption.
  ///
  /// In en, this message translates to:
  /// **'From purchase prices'**
  String get stockValueCaption;

  /// No description provided for @exportExcel.
  ///
  /// In en, this message translates to:
  /// **'Export to Excel'**
  String get exportExcel;

  /// No description provided for @exportExcelCaption.
  ///
  /// In en, this message translates to:
  /// **'Stock list + last 90 days history'**
  String get exportExcelCaption;

  /// No description provided for @spacePersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get spacePersonal;

  /// No description provided for @spaceBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business (UMKM)'**
  String get spaceBusiness;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @documentSim.
  ///
  /// In en, this message translates to:
  /// **'Driving licence (SIM)'**
  String get documentSim;

  /// No description provided for @documentStnk.
  ///
  /// In en, this message translates to:
  /// **'Vehicle registration (STNK)'**
  String get documentStnk;

  /// No description provided for @documentPassport.
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get documentPassport;

  /// No description provided for @addDocument.
  ///
  /// In en, this message translates to:
  /// **'Add Document'**
  String get addDocument;

  /// No description provided for @editDocument.
  ///
  /// In en, this message translates to:
  /// **'Edit Document'**
  String get editDocument;

  /// No description provided for @documentLabel.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get documentLabel;

  /// No description provided for @documentLabelHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. SIM C, motorbike STNK'**
  String get documentLabelHint;

  /// No description provided for @validUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get validUntil;

  /// No description provided for @noDocuments.
  ///
  /// In en, this message translates to:
  /// **'No documents yet'**
  String get noDocuments;

  /// No description provided for @deleteDocument.
  ///
  /// In en, this message translates to:
  /// **'Delete document'**
  String get deleteDocument;

  /// No description provided for @documentPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Only the type, label and expiry date are stored. No document numbers or photos.'**
  String get documentPrivacyNote;

  /// No description provided for @documentReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Document reminder'**
  String get documentReminderTitle;

  /// No description provided for @docExpiresTomorrow.
  ///
  /// In en, this message translates to:
  /// **'expires tomorrow'**
  String get docExpiresTomorrow;

  /// No description provided for @docExpiresToday.
  ///
  /// In en, this message translates to:
  /// **'expires today'**
  String get docExpiresToday;

  /// No description provided for @docExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get docExpired;

  /// No description provided for @scheduledReminders.
  ///
  /// In en, this message translates to:
  /// **'Scheduled reminders'**
  String get scheduledReminders;

  /// No description provided for @sendTestNotification.
  ///
  /// In en, this message translates to:
  /// **'Send test notification'**
  String get sendTestNotification;

  /// No description provided for @testNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'This is a test notification from Never Expired'**
  String get testNotificationBody;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Expiry reminder'**
  String get reminderTitle;

  /// No description provided for @reminderIn6Months.
  ///
  /// In en, this message translates to:
  /// **'expires in 6 months'**
  String get reminderIn6Months;

  /// No description provided for @reminderIn3Months.
  ///
  /// In en, this message translates to:
  /// **'expires in 3 months'**
  String get reminderIn3Months;

  /// No description provided for @reminderIn1Month.
  ///
  /// In en, this message translates to:
  /// **'expires in 1 month'**
  String get reminderIn1Month;

  /// No description provided for @reminderIn7Days.
  ///
  /// In en, this message translates to:
  /// **'expires in 7 days'**
  String get reminderIn7Days;

  /// No description provided for @reminderTomorrow.
  ///
  /// In en, this message translates to:
  /// **'expires tomorrow. Do you still have it?'**
  String get reminderTomorrow;

  /// No description provided for @reminderToday.
  ///
  /// In en, this message translates to:
  /// **'expires today. Do you still have it?'**
  String get reminderToday;

  /// No description provided for @answerUsedUp.
  ///
  /// In en, this message translates to:
  /// **'Used up'**
  String get answerUsedUp;

  /// No description provided for @answerDiscarded.
  ///
  /// In en, this message translates to:
  /// **'Discarded'**
  String get answerDiscarded;

  /// No description provided for @answerStillHave.
  ///
  /// In en, this message translates to:
  /// **'Still have it'**
  String get answerStillHave;

  /// No description provided for @answerSaved.
  ///
  /// In en, this message translates to:
  /// **'Answer saved'**
  String get answerSaved;

  /// No description provided for @reminderSettings.
  ///
  /// In en, this message translates to:
  /// **'Expiry reminders'**
  String get reminderSettings;

  /// No description provided for @reminderEnabled.
  ///
  /// In en, this message translates to:
  /// **'Turn on reminders'**
  String get reminderEnabled;

  /// No description provided for @reminderSchedule.
  ///
  /// In en, this message translates to:
  /// **'Sent 6 months, 3 months, 1 month, 7 days and 1 day before expiry, and on the expiry day.'**
  String get reminderSchedule;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get reminderTime;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @inventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventory;

  /// No description provided for @totalItems.
  ///
  /// In en, this message translates to:
  /// **'Total Items'**
  String get totalItems;

  /// No description provided for @uniqueProducts.
  ///
  /// In en, this message translates to:
  /// **'Unique products'**
  String get uniqueProducts;

  /// No description provided for @totalBatches.
  ///
  /// In en, this message translates to:
  /// **'Total Batches'**
  String get totalBatches;

  /// No description provided for @activeBatches.
  ///
  /// In en, this message translates to:
  /// **'Active batches'**
  String get activeBatches;

  /// No description provided for @attention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get attention;

  /// No description provided for @recall.
  ///
  /// In en, this message translates to:
  /// **'Recall'**
  String get recall;

  /// No description provided for @expiredLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Expired (7 days)'**
  String get expiredLast7Days;

  /// No description provided for @within0To7Days.
  ///
  /// In en, this message translates to:
  /// **'0–7 days'**
  String get within0To7Days;

  /// No description provided for @within8To30Days.
  ///
  /// In en, this message translates to:
  /// **'8–30 days'**
  String get within8To30Days;

  /// No description provided for @minimumStock.
  ///
  /// In en, this message translates to:
  /// **'Minimum stock'**
  String get minimumStock;

  /// No description provided for @nearestExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soonest'**
  String get nearestExpiry;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick Access'**
  String get quickAccess;

  /// No description provided for @stockIn.
  ///
  /// In en, this message translates to:
  /// **'Stock In'**
  String get stockIn;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @last3Days.
  ///
  /// In en, this message translates to:
  /// **'3 days'**
  String get last3Days;

  /// No description provided for @noActivity.
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get noActivity;

  /// No description provided for @expiredTag.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expiredTag;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @movementIn.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get movementIn;

  /// No description provided for @movementOut.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get movementOut;

  /// No description provided for @movementAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get movementAdjust;

  /// No description provided for @selectProduct.
  ///
  /// In en, this message translates to:
  /// **'Select product'**
  String get selectProduct;

  /// No description provided for @batch.
  ///
  /// In en, this message translates to:
  /// **'batch'**
  String get batch;

  /// No description provided for @batchCode.
  ///
  /// In en, this message translates to:
  /// **'Batch code'**
  String get batchCode;

  /// No description provided for @stockOut.
  ///
  /// In en, this message translates to:
  /// **'Stock Out'**
  String get stockOut;

  /// No description provided for @quantityToTake.
  ///
  /// In en, this message translates to:
  /// **'Quantity to take out'**
  String get quantityToTake;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @reasonUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get reasonUsed;

  /// No description provided for @reasonSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get reasonSold;

  /// No description provided for @reasonDiscarded.
  ///
  /// In en, this message translates to:
  /// **'Discarded'**
  String get reasonDiscarded;

  /// No description provided for @reasonDamaged.
  ///
  /// In en, this message translates to:
  /// **'Damaged'**
  String get reasonDamaged;

  /// No description provided for @reasonLost.
  ///
  /// In en, this message translates to:
  /// **'Lost'**
  String get reasonLost;

  /// No description provided for @reasonWrongInput.
  ///
  /// In en, this message translates to:
  /// **'Wrong input'**
  String get reasonWrongInput;

  /// No description provided for @selectReason.
  ///
  /// In en, this message translates to:
  /// **'Why is the quantity reduced?'**
  String get selectReason;

  /// No description provided for @fefoSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Earliest expiry is taken first. You can change the amounts.'**
  String get fefoSuggestion;

  /// No description provided for @useFefoSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Use suggestion'**
  String get useFefoSuggestion;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @takeFromBatch.
  ///
  /// In en, this message translates to:
  /// **'Take'**
  String get takeFromBatch;

  /// No description provided for @allocationMismatch.
  ///
  /// In en, this message translates to:
  /// **'Total taken must equal the quantity'**
  String get allocationMismatch;

  /// No description provided for @quantityExceedsStock.
  ///
  /// In en, this message translates to:
  /// **'Quantity exceeds available stock'**
  String get quantityExceedsStock;

  /// No description provided for @noActiveBatches.
  ///
  /// In en, this message translates to:
  /// **'No active batches'**
  String get noActiveBatches;

  /// No description provided for @totalStock.
  ///
  /// In en, this message translates to:
  /// **'Total stock'**
  String get totalStock;

  /// No description provided for @addNewPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add new photo'**
  String get addNewPhoto;

  /// No description provided for @selectPhotoFrom.
  ///
  /// In en, this message translates to:
  /// **'Select image source'**
  String get selectPhotoFrom;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @barcodeNumber.
  ///
  /// In en, this message translates to:
  /// **'Barcode number'**
  String get barcodeNumber;

  /// No description provided for @inputBarcodeNumber.
  ///
  /// In en, this message translates to:
  /// **'Input barcode number'**
  String get inputBarcodeNumber;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @selectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get selectCategory;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @inputTitle.
  ///
  /// In en, this message translates to:
  /// **'Input title'**
  String get inputTitle;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @inputDescription.
  ///
  /// In en, this message translates to:
  /// **'Input description'**
  String get inputDescription;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @weightPerItem.
  ///
  /// In en, this message translates to:
  /// **'Weight per item'**
  String get weightPerItem;

  /// No description provided for @inputWeight.
  ///
  /// In en, this message translates to:
  /// **'Input weight'**
  String get inputWeight;

  /// No description provided for @weightUnit.
  ///
  /// In en, this message translates to:
  /// **'Weight unit'**
  String get weightUnit;

  /// No description provided for @inputWeightUnit.
  ///
  /// In en, this message translates to:
  /// **'Input unit'**
  String get inputWeightUnit;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select location'**
  String get selectLocation;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @inputQuantity.
  ///
  /// In en, this message translates to:
  /// **'Input quantity'**
  String get inputQuantity;

  /// No description provided for @expirationDate.
  ///
  /// In en, this message translates to:
  /// **'Expiration date'**
  String get expirationDate;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get selectDate;

  /// No description provided for @weekUnit.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get weekUnit;

  /// No description provided for @monthUnit.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get monthUnit;

  /// No description provided for @yearUnit.
  ///
  /// In en, this message translates to:
  /// **'Y'**
  String get yearUnit;

  /// No description provided for @onlyNumber.
  ///
  /// In en, this message translates to:
  /// **'Only number are allowed'**
  String get onlyNumber;

  /// No description provided for @historySubmitNewProduct.
  ///
  /// In en, this message translates to:
  /// **'History submit new product'**
  String get historySubmitNewProduct;

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetails;

  /// No description provided for @areYouSureWantDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure want delete this {item}'**
  String areYouSureWantDelete(String item);

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success {item}'**
  String success(String item);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @failedDelete.
  ///
  /// In en, this message translates to:
  /// **'Failed delete {item}'**
  String failedDelete(String item);

  /// No description provided for @afterDeletingThis.
  ///
  /// In en, this message translates to:
  /// **'After deleting this, all the user’s data will be deleted permanently'**
  String get afterDeletingThis;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @displays.
  ///
  /// In en, this message translates to:
  /// **'Displays'**
  String get displays;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @areYouSureWantLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure want logout'**
  String get areYouSureWantLogout;

  /// No description provided for @youWillLogoutFromThisAccount.
  ///
  /// In en, this message translates to:
  /// **'You will logout from this account'**
  String get youWillLogoutFromThisAccount;

  /// No description provided for @productLocations.
  ///
  /// In en, this message translates to:
  /// **'Product locations'**
  String get productLocations;

  /// No description provided for @getProducts.
  ///
  /// In en, this message translates to:
  /// **'get products'**
  String get getProducts;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @searchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search products'**
  String get searchProducts;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @yourProducts.
  ///
  /// In en, this message translates to:
  /// **'Your products'**
  String get yourProducts;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @addProductLocation.
  ///
  /// In en, this message translates to:
  /// **'Add product location'**
  String get addProductLocation;

  /// No description provided for @editProductLocation.
  ///
  /// In en, this message translates to:
  /// **'Edit product location'**
  String get editProductLocation;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @inputLocation.
  ///
  /// In en, this message translates to:
  /// **'Input location'**
  String get inputLocation;

  /// No description provided for @displaySettings.
  ///
  /// In en, this message translates to:
  /// **'Display Settings'**
  String get displaySettings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @localLanguage.
  ///
  /// In en, this message translates to:
  /// **'Local language'**
  String get localLanguage;

  /// No description provided for @showLocalLanguageBasedOn.
  ///
  /// In en, this message translates to:
  /// **'Show language based on your local language'**
  String get showLocalLanguageBasedOn;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get selectLanguage;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'change language'**
  String get changeLanguage;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @latestUpdated.
  ///
  /// In en, this message translates to:
  /// **'Latest updated'**
  String get latestUpdated;

  /// No description provided for @soonest.
  ///
  /// In en, this message translates to:
  /// **'Soonest'**
  String get soonest;

  /// No description provided for @oldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldest;

  /// No description provided for @editQuantity.
  ///
  /// In en, this message translates to:
  /// **'Edit quantity'**
  String get editQuantity;

  /// No description provided for @confirmChangeQuantity.
  ///
  /// In en, this message translates to:
  /// **'Confirm Edit Quantity'**
  String get confirmChangeQuantity;

  /// No description provided for @deleteProductBecauseQuantityLessThanOne.
  ///
  /// In en, this message translates to:
  /// **'The quantity is 0, so this batch will be moved to the archive'**
  String get deleteProductBecauseQuantityLessThanOne;

  /// No description provided for @cannotStartWithZero.
  ///
  /// In en, this message translates to:
  /// **'Cannot start with zero'**
  String get cannotStartWithZero;

  /// No description provided for @refreshTheProducts.
  ///
  /// In en, this message translates to:
  /// **'Refresh the products to see new product'**
  String get refreshTheProducts;

  /// No description provided for @pleaseTypeSomething.
  ///
  /// In en, this message translates to:
  /// **'Please type something'**
  String get pleaseTypeSomething;

  /// No description provided for @allDataHaveBeenLoaded.
  ///
  /// In en, this message translates to:
  /// **'All data have been loaded'**
  String get allDataHaveBeenLoaded;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Load failed'**
  String get loadFailed;

  /// No description provided for @releaseToLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Release to load more'**
  String get releaseToLoadMore;

  /// No description provided for @pullUpLoad.
  ///
  /// In en, this message translates to:
  /// **'Pull up load'**
  String get pullUpLoad;

  /// No description provided for @refreshCompleted.
  ///
  /// In en, this message translates to:
  /// **'Refresh completed'**
  String get refreshCompleted;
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
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
