// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboardingItemFirstTitle =>
      'Note the expiration date of your products';

  @override
  String get onboardingItemFirstDescription =>
      'You can note the expiration date of your products and get notifications when they expire.';

  @override
  String get onboardingItemSecondTitle => 'Group your products easily';

  @override
  String get onboardingItemSecondDescription =>
      'You can group your products by category and easily access them.';

  @override
  String get onboardingItemThirdTitle => 'Get expired notifications';

  @override
  String get onboardingItemThirdDescription =>
      'You can get notifications when your products expire.';

  @override
  String get next => 'Next';

  @override
  String get signUp => 'Sign Up';

  @override
  String get iHaveAnAccount => 'I have an acount';

  @override
  String get name => 'Name';

  @override
  String get namePlaceholder => 'Enter your name';

  @override
  String get email => 'Email';

  @override
  String get emailPlaceholder => 'Enter your email';

  @override
  String get password => 'Password';

  @override
  String get passwordPlaceholder => 'Enter your password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get confirmPasswordPlaceholder => 'Confirm your password';

  @override
  String get bySigningUp => 'By signing up';

  @override
  String get youAgreeToThe => 'you agree to the';

  @override
  String get agreeAndSignUp => 'Agree and Sign Up';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get cannotBeEmpty => 'Cannot be empty';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get passwordsMustBe6Characters =>
      'Passwords must be at least 6 characters';

  @override
  String get passwordMustContainLetter =>
      'Password must contain at least one letter';

  @override
  String get passwordMustContainNumber =>
      'Password must contain at least one number';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get signUpSuccess => 'Sign up success';

  @override
  String get signUpError => 'Sign up failed';

  @override
  String get checkEmailConfirmation => 'Check your email for confirmation';

  @override
  String get signIn => 'Sign In';

  @override
  String get canNotSignIn => 'Can\'t sign in';

  @override
  String get iDontHaveAnAccount => 'I don\'t have an account';

  @override
  String get signInSuccess => 'Sign in success';

  @override
  String get signInError => 'Sign in failed';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get sendResetPasswordEmail => 'Send Reset Email';

  @override
  String get resetPasswordLinkSentSuccess =>
      'Reset password link sent successfully';

  @override
  String get resetPasswordLinkSentError => 'Reset password link sent failed';

  @override
  String get changePassword => 'Change Password';

  @override
  String get changePasswordSuccess => 'Change password success';

  @override
  String get changePasswordError => 'Change password failed';

  @override
  String get dataNotFound => 'Data not found';

  @override
  String get ifDataExistWillShowHere => 'If data exists will show here';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get pleaseTryAgainLater => 'Please try again later';

  @override
  String productNotFound(String productName) {
    return '$productName not found';
  }

  @override
  String get notFound => 'Not found';

  @override
  String get product => 'Product';

  @override
  String get checkingProduct => 'Checking Product';

  @override
  String get scanProduct => 'Scan Product';

  @override
  String get addNewProduct => 'Add new product';

  @override
  String get addProduct => 'Add product';

  @override
  String get photos => 'Photos';

  @override
  String get details => 'Details';

  @override
  String get quantityAndExpirationDate => 'Quantity and Expiration Date';

  @override
  String get reviewAndConfirmation => 'Review and Confirmation';

  @override
  String get saveData => 'Save data';

  @override
  String get back => 'Back';

  @override
  String areYouSureWantSave(String item) {
    return 'Are you sure want save this $item';
  }

  @override
  String get makeSureDataIsCorrect => 'Make sure your data is correct';

  @override
  String get submit => 'Submit';

  @override
  String get areYouSureWantBack => 'Are you sure want close this page';

  @override
  String get allYourFilledDataWillBeLose => 'All your filled data will be lose';

  @override
  String get successSubmitNewProduct => 'Successfully submit new product';

  @override
  String get weWillReviewYourProduct =>
      'We will review the products you submit soon';

  @override
  String failed(String item) {
    return 'Failed $item';
  }

  @override
  String get submitProduct => 'submit product';

  @override
  String get frontPhoto => 'Front Photo';

  @override
  String get backPhoto => 'Back Photo';

  @override
  String get photosRequired => 'Front and back photos are required';

  @override
  String get addNewPhoto => 'Add new photo';

  @override
  String get selectPhotoFrom => 'Select image source';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get barcodeNumber => 'Barcode number';

  @override
  String get inputBarcodeNumber => 'Input barcode number';

  @override
  String get category => 'Category';

  @override
  String get selectCategory => 'Select category';

  @override
  String get title => 'Title';

  @override
  String get inputTitle => 'Input title';

  @override
  String get description => 'Description';

  @override
  String get inputDescription => 'Input description';

  @override
  String get optional => 'Optional';

  @override
  String get weightPerItem => 'Weight per item';

  @override
  String get inputWeight => 'Input weight';

  @override
  String get weightUnit => 'Weight unit';

  @override
  String get inputWeightUnit => 'Input unit';

  @override
  String get location => 'Location';

  @override
  String get selectLocation => 'Select location';

  @override
  String get quantity => 'Quantity';

  @override
  String get inputQuantity => 'Input quantity';

  @override
  String get expirationDate => 'Expiration date';

  @override
  String get selectDate => 'Select date';

  @override
  String get weekUnit => 'W';

  @override
  String get monthUnit => 'M';

  @override
  String get yearUnit => 'Y';

  @override
  String get onlyNumber => 'Only number are allowed';

  @override
  String get historySubmitNewProduct => 'History submit new product';

  @override
  String get productDetails => 'Product Details';

  @override
  String areYouSureWantDelete(String item) {
    return 'Are you sure want delete this $item';
  }

  @override
  String success(String item) {
    return 'Success $item';
  }

  @override
  String get delete => 'Delete';

  @override
  String failedDelete(String item) {
    return 'Failed delete $item';
  }

  @override
  String get afterDeletingThis =>
      'After deleting this, all the user’s data will be deleted permanently';

  @override
  String get settings => 'Settings';

  @override
  String get notifications => 'Notifications';

  @override
  String get displays => 'Displays';

  @override
  String get logout => 'Logout';

  @override
  String get areYouSureWantLogout => 'Are you sure want logout';

  @override
  String get youWillLogoutFromThisAccount =>
      'You will logout from this account';

  @override
  String get productLocations => 'Product locations';

  @override
  String get getProducts => 'get products';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get searchProducts => 'Search products';

  @override
  String get reset => 'Reset';

  @override
  String get apply => 'Apply';

  @override
  String get filter => 'Filter';

  @override
  String get sort => 'Sort';

  @override
  String get yourProducts => 'Your products';

  @override
  String get status => 'Status';

  @override
  String get addProductLocation => 'Add product location';

  @override
  String get editProductLocation => 'Edit product location';

  @override
  String get save => 'Save';

  @override
  String get inputLocation => 'Input location';

  @override
  String get displaySettings => 'Display Settings';

  @override
  String get language => 'Language';

  @override
  String get localLanguage => 'Local language';

  @override
  String get showLocalLanguageBasedOn =>
      'Show language based on your local language';

  @override
  String get selectLanguage => 'Select language';

  @override
  String get changeLanguage => 'change language';

  @override
  String get loading => 'Loading';

  @override
  String get all => 'All';

  @override
  String get latestUpdated => 'Latest updated';

  @override
  String get soonest => 'Soonest';

  @override
  String get oldest => 'Oldest';

  @override
  String get editQuantity => 'Edit quantity';

  @override
  String get confirmChangeQuantity => 'Confirm Edit Quantity';

  @override
  String get deleteProductBecauseQuantityLessThanOne =>
      'The quantity is 0, so this batch will be moved to the archive';

  @override
  String get cannotStartWithZero => 'Cannot start with zero';

  @override
  String get refreshTheProducts => 'Refresh the products to see new product';

  @override
  String get pleaseTypeSomething => 'Please type something';

  @override
  String get allDataHaveBeenLoaded => 'All data have been loaded';

  @override
  String get loadFailed => 'Load failed';

  @override
  String get releaseToLoadMore => 'Release to load more';

  @override
  String get pullUpLoad => 'Pull up load';

  @override
  String get refreshCompleted => 'Refresh completed';

  @override
  String get batchCode => 'Batch code';

  @override
  String get stockOut => 'Stock Out';

  @override
  String get quantityToTake => 'Quantity to take out';

  @override
  String get reason => 'Reason';

  @override
  String get reasonUsed => 'Used';

  @override
  String get reasonSold => 'Sold';

  @override
  String get reasonDiscarded => 'Discarded';

  @override
  String get reasonDamaged => 'Damaged';

  @override
  String get reasonLost => 'Lost';

  @override
  String get reasonWrongInput => 'Wrong input';

  @override
  String get selectReason => 'Why is the quantity reduced?';

  @override
  String get fefoSuggestion => 'Earliest expiry is taken first. You can change the amounts.';

  @override
  String get useFefoSuggestion => 'Use suggestion';

  @override
  String get remaining => 'Remaining';

  @override
  String get takeFromBatch => 'Take';

  @override
  String get allocationMismatch => 'Total taken must equal the quantity';

  @override
  String get quantityExceedsStock => 'Quantity exceeds available stock';

  @override
  String get noActiveBatches => 'No active batches';

  @override
  String get totalStock => 'Total stock';

  @override
  String get summary => 'Summary';

  @override
  String get inventory => 'Inventory';

  @override
  String get totalItems => 'Total Items';

  @override
  String get uniqueProducts => 'Unique products';

  @override
  String get totalBatches => 'Total Batches';

  @override
  String get activeBatches => 'Active batches';

  @override
  String get attention => 'Needs attention';

  @override
  String get recall => 'Recall';

  @override
  String get expiredLast7Days => 'Expired (7 days)';

  @override
  String get within0To7Days => '0–7 days';

  @override
  String get within8To30Days => '8–30 days';

  @override
  String get minimumStock => 'Minimum stock';

  @override
  String get nearestExpiry => 'Expiring Soonest';

  @override
  String get seeAll => 'See all';

  @override
  String get quickAccess => 'Quick Access';

  @override
  String get stockIn => 'Stock In';

  @override
  String get scan => 'Scan';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get last3Days => '3 days';

  @override
  String get noActivity => 'No activity yet';

  @override
  String get expiredTag => 'Expired';

  @override
  String get today => 'Today';

  @override
  String get days => 'days';

  @override
  String get movementIn => 'In';

  @override
  String get movementOut => 'Out';

  @override
  String get movementAdjust => 'Adjustment';

  @override
  String get selectProduct => 'Select product';

  @override
  String get batch => 'batch';

  @override
  String get reminderTitle => 'Expiry reminder';

  @override
  String get reminderIn6Months => 'expires in 6 months';

  @override
  String get reminderIn3Months => 'expires in 3 months';

  @override
  String get reminderIn1Month => 'expires in 1 month';

  @override
  String get reminderIn7Days => 'expires in 7 days';

  @override
  String get reminderTomorrow => 'expires tomorrow. Do you still have it?';

  @override
  String get reminderToday => 'expires today. Do you still have it?';

  @override
  String get answerUsedUp => 'Used up';

  @override
  String get answerDiscarded => 'Discarded';

  @override
  String get answerStillHave => 'Still have it';

  @override
  String get answerSaved => 'Answer saved';

  @override
  String get reminderSettings => 'Expiry reminders';

  @override
  String get reminderEnabled => 'Turn on reminders';

  @override
  String get reminderSchedule => 'Sent 6 months, 3 months, 1 month, 7 days and 1 day before expiry, and on the expiry day.';

  @override
  String get reminderTime => 'Reminder time';

  @override
  String get scheduledReminders => 'Scheduled reminders';

  @override
  String get sendTestNotification => 'Send test notification';

  @override
  String get testNotificationBody => 'This is a test notification from Never Expired';

  @override
  String get documents => 'Documents';

  @override
  String get documentSim => 'Driving licence (SIM)';

  @override
  String get documentStnk => 'Vehicle registration (STNK)';

  @override
  String get documentPassport => 'Passport';

  @override
  String get addDocument => 'Add Document';

  @override
  String get editDocument => 'Edit Document';

  @override
  String get documentLabel => 'Label (optional)';

  @override
  String get documentLabelHint => 'e.g. SIM C, motorbike STNK';

  @override
  String get validUntil => 'Valid until';

  @override
  String get noDocuments => 'No documents yet';

  @override
  String get deleteDocument => 'Delete document';

  @override
  String get documentPrivacyNote => 'Only the type, label and expiry date are stored. No document numbers or photos.';

  @override
  String get documentReminderTitle => 'Document reminder';

  @override
  String get docExpiresTomorrow => 'expires tomorrow';

  @override
  String get docExpiresToday => 'expires today';

  @override
  String get docExpired => 'Expired';

  @override
  String get spacePersonal => 'Personal';

  @override
  String get spaceBusiness => 'Business (UMKM)';

  @override
  String get purchasePrice => 'Purchase price per unit (optional)';

  @override
  String get purchasePriceHint => 'e.g. 15000';

  @override
  String get stockValue => 'Stock value';

  @override
  String get riskValue => 'Value at risk';

  @override
  String get riskValueCaption => 'Expired or ≤30 days';

  @override
  String get stockValueCaption => 'From purchase prices';

  @override
  String get exportExcel => 'Export to Excel';

  @override
  String get exportExcelCaption => 'Stock list + last 90 days history';

  @override
  String get tempBarcode => 'Temporary barcode';

  @override
  String get tempBarcodeInfo => 'For your own products without an official barcode. Codes start with 2 (GS1 range for limited circulation), so they never clash with official barcodes. Print the label, then register the product so it can be scanned.';

  @override
  String get noTempBarcode => 'No temporary barcodes yet';

  @override
  String get createTempBarcode => 'Create new barcode';

  @override
  String get shareOrPrint => 'Share / Print';

  @override
  String get registerProduct => 'Register product';

  @override
  String get tempBarcodeCaption => 'For products without an official barcode';

  @override
  String get tempBarcodeUsed => 'Already used for';

  @override
  String get enterPin => 'Enter your PIN';

  @override
  String get createPin => 'Create a 6-digit PIN';

  @override
  String get confirmPin => 'Re-enter your PIN';

  @override
  String get pinMismatch => 'PINs do not match, try again';

  @override
  String get wrongPin => 'Wrong PIN, attempts left';

  @override
  String get forgotPin => 'Forgot PIN? Log out';

  @override
  String get accountSecurity => 'Account & security';

  @override
  String get appPin => 'App PIN';

  @override
  String get appPinCaption => 'Asked every time the app is opened or left for more than 1 minute. Stored only on this phone.';

  @override
  String get changePin => 'Change PIN';

  @override
  String get activeDevice => 'Active device: this phone';

  @override
  String get activeDeviceCaption => 'An account can be used on one device at a time. Logging in on another phone logs this one out.';

  @override
  String get moveLocation => 'Move location';

  @override
  String get moveToLocation => 'Move to which location?';

  @override
  String get noOtherLocation => 'No other location yet. Add one in Settings > Locations.';

  @override
  String get movedToLocation => 'Moved to';

  @override
  String get moveAllItemsHere => 'Move all items in this location to…';

  @override
  String get movementMove => 'Moved';

  @override
  String get emailReminder => 'Daily reminder email';

  @override
  String get emailReminderCaption => 'One summary email at 07:00 when items or documents reach a reminder point.';

  @override
  String get umkmLegalTitle => 'Product legality (MSME)';

  @override
  String get umkmLegalHint => 'Helps the admin verify MSME products. Fill in according to the packaging.';

  @override
  String get permitType => 'Distribution permit';

  @override
  String get selectPermitType => 'Select permit type';

  @override
  String get permitNone => 'None yet';

  @override
  String get permitOther => 'Other';

  @override
  String get permitNumber => 'Permit number';

  @override
  String get inputPermitNumber => 'e.g. P-IRT 2063201010123-26';

  @override
  String get selfMadeStatement => 'I declare this product is made by my own business.';

  @override
  String get selfMadeRequired => 'Required for products with a temporary barcode.';

  @override
  String get userGuide => 'User guide';

  @override
  String get userGuideOpenFailed => 'Could not open the user guide.';

  @override
  String get region => 'Region';

  @override
  String get regionCaption => 'Your district, used only for anonymous statistics per area.';

  @override
  String get regionDetect => 'Detect automatically (GPS)';

  @override
  String get regionManualTitle => 'Or fill in manually';

  @override
  String get regionDistrict => 'District (kecamatan)';

  @override
  String get regionCity => 'City / regency';

  @override
  String get regionProvince => 'Province';

  @override
  String get regionSaved => 'Region saved.';

  @override
  String get regionPermissionDenied => 'Location permission denied. Allow it in app settings, or fill in manually.';

  @override
  String get regionServiceOff => 'Location is turned off. Turn it on, then try again.';

  @override
  String get regionDetectFailed => 'Could not detect your region. Fill it in manually.';

  @override
  String get regionFillCityDistrict => 'Select province, city and district.';

  @override
  String get regionPrivacy => 'Only the area name is stored, never your exact location.';

  @override
  String get regionPromptTitle => 'Set your region?';

  @override
  String get regionPromptBody => 'Never Expired uses your district for anonymous statistics per area. Only the area name is stored, never your exact location. You can change it anytime in Settings > Region.';

  @override
  String get regionSetLater => 'Region not set. You can set it later in Settings > Region.';

  @override
  String get later => 'Later';

  @override
  String get allow => 'Allow';

  @override
  String get recallTitle => 'PRODUCT RECALL';

  @override
  String get recallAdvice => 'Do not consume, use, or sell this batch. Follow the instructions from the manufacturer/BPOM.';

  @override
  String get recallSource => 'Source';

  @override
  String get recallRecordAnyway => 'Record anyway';

  @override
  String get recallBannerText => 'recalled (withdrawn from the market) — tap for details';

  @override
  String get sponsored => 'Sponsored';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountDesc => 'Your account, all items, stock history, documents, locations and notifications will be permanently deleted. This cannot be undone. Type HAPUS to confirm.';

  @override
  String get deleteAccountDone => 'Your account has been deleted';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get notifApprovedTitle => 'Product approved';

  @override
  String get notifApprovedPrefix => 'Your product';

  @override
  String get notifApprovedSuffix => 'has been approved and added to the catalog.';

  @override
  String get adminAccountBlocked => 'Admin accounts can only be used in the web admin panel. Please register a different email to use the app.';
}
