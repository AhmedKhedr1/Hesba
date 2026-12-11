// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Welcome Back`
  String get welcomeBack {
    return Intl.message(
      'Welcome Back',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to keep track of your expenses`
  String get loginSubtitle {
    return Intl.message(
      'Sign in to keep track of your expenses',
      name: 'loginSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Enter your email`
  String get enterEmail {
    return Intl.message(
      'Enter your email',
      name: 'enterEmail',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get login {
    return Intl.message('Log In', name: 'login', desc: '', args: []);
  }

  /// `Don't have an account ?`
  String get dontHaveAccount {
    return Intl.message(
      'Don\'t have an account ?',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `OR`
  String get Or {
    return Intl.message('OR', name: 'Or', desc: '', args: []);
  }

  /// `I agree to the Privacy Policy and Terms`
  String get agreeToTerms {
    return Intl.message(
      'I agree to the Privacy Policy and Terms',
      name: 'agreeToTerms',
      desc: '',
      args: [],
    );
  }

  /// `Create New Account`
  String get createNewAccount {
    return Intl.message(
      'Create New Account',
      name: 'createNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `Start tracking your expenses in just one minute`
  String get signupSubtitle {
    return Intl.message(
      'Start tracking your expenses in just one minute',
      name: 'signupSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get continueWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get emailRequired {
    return Intl.message(
      'Please enter your email',
      name: 'emailRequired',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email address`
  String get emailInvalid {
    return Intl.message(
      'Invalid email address',
      name: 'emailInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get passwordRequired {
    return Intl.message(
      'Please enter your password',
      name: 'passwordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get passwordTooShort {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'passwordTooShort',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get nameRequired {
    return Intl.message(
      'Please enter your name',
      name: 'nameRequired',
      desc: '',
      args: [],
    );
  }

  /// `Name is too short`
  String get nameTooShort {
    return Intl.message(
      'Name is too short',
      name: 'nameTooShort',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get confirmPasswordRequired {
    return Intl.message(
      'Please confirm your password',
      name: 'confirmPasswordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatch {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Name must contain letters only`
  String get nameInvalid {
    return Intl.message(
      'Name must contain letters only',
      name: 'nameInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Use an uppercase letter (A), a lowercase letter (a), and a special character (@ or #).`
  String get passwordInvalid {
    return Intl.message(
      'Use an uppercase letter (A), a lowercase letter (a), and a special character (@ or #).',
      name: 'passwordInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Start tracking your expenses in just one minute`
  String get startTrackingExpenses {
    return Intl.message(
      'Start tracking your expenses in just one minute',
      name: 'startTrackingExpenses',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get fullName {
    return Intl.message('Full Name', name: 'fullName', desc: '', args: []);
  }

  /// `Enter your full name`
  String get enterFullName {
    return Intl.message(
      'Enter your full name',
      name: 'enterFullName',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the`
  String get iAgreeTo {
    return Intl.message('I agree to the', name: 'iAgreeTo', desc: '', args: []);
  }

  /// `Terms`
  String get termsAndConditions {
    return Intl.message(
      'Terms',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `and`
  String get and {
    return Intl.message('and', name: 'and', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `You must accept the terms and privacy policy to continue`
  String get mustAcceptTerms {
    return Intl.message(
      'You must accept the terms and privacy policy to continue',
      name: 'mustAcceptTerms',
      desc: '',
      args: [],
    );
  }

  /// `Acceptance of Terms`
  String get termsAcceptanceTitle {
    return Intl.message(
      'Acceptance of Terms',
      name: 'termsAcceptanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `By accessing or using the Hesba application, you expressly acknowledge and agree unconditionally to comply with all the terms of this agreement and its associated Privacy Policy.`
  String get termsAcceptanceDescription {
    return Intl.message(
      'By accessing or using the Hesba application, you expressly acknowledge and agree unconditionally to comply with all the terms of this agreement and its associated Privacy Policy.',
      name: 'termsAcceptanceDescription',
      desc: '',
      args: [],
    );
  }

  /// `Application Usage`
  String get appUsageTitle {
    return Intl.message(
      'Application Usage',
      name: 'appUsageTitle',
      desc: '',
      args: [],
    );
  }

  /// `The application is available for personal, non-commercial use to manage and track daily expenses. It is prohibited to use it for any unlawful activities or attempt to disrupt its servers or systems.`
  String get appUsageDescription {
    return Intl.message(
      'The application is available for personal, non-commercial use to manage and track daily expenses. It is prohibited to use it for any unlawful activities or attempt to disrupt its servers or systems.',
      name: 'appUsageDescription',
      desc: '',
      args: [],
    );
  }

  /// `Account and Responsibility`
  String get accountResponsibilityTitle {
    return Intl.message(
      'Account and Responsibility',
      name: 'accountResponsibilityTitle',
      desc: '',
      args: [],
    );
  }

  /// `The user is fully responsible for maintaining the confidentiality of their login credentials and password, as well as all activities and transactions performed through their account.`
  String get accountResponsibilityDescription {
    return Intl.message(
      'The user is fully responsible for maintaining the confidentiality of their login credentials and password, as well as all activities and transactions performed through their account.',
      name: 'accountResponsibilityDescription',
      desc: '',
      args: [],
    );
  }

  /// `Data Accuracy`
  String get dataAccuracyTitle {
    return Intl.message(
      'Data Accuracy',
      name: 'dataAccuracyTitle',
      desc: '',
      args: [],
    );
  }

  /// `The user acknowledges that all financial information and expenses entered are their direct responsibility. The application provides reports based on the information supplied without providing binding financial advice.`
  String get dataAccuracyDescription {
    return Intl.message(
      'The user acknowledges that all financial information and expenses entered are their direct responsibility. The application provides reports based on the information supplied without providing binding financial advice.',
      name: 'dataAccuracyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Account Deletion and Suspension`
  String get accountDeletionTitle {
    return Intl.message(
      'Account Deletion and Suspension',
      name: 'accountDeletionTitle',
      desc: '',
      args: [],
    );
  }

  /// `The user has the right to request account closure and deletion of all saved financial data at any time through the application settings. The application management also reserves the right to suspend any account that violates these terms.`
  String get accountDeletionDescription {
    return Intl.message(
      'The user has the right to request account closure and deletion of all saved financial data at any time through the application settings. The application management also reserves the right to suspend any account that violates these terms.',
      name: 'accountDeletionDescription',
      desc: '',
      args: [],
    );
  }

  /// `Data Collection`
  String get dataCollectionTitle {
    return Intl.message(
      'Data Collection',
      name: 'dataCollectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Hesba collects the data necessary to provide its services and improve the user experience.`
  String get dataCollectionDescription {
    return Intl.message(
      'Hesba collects the data necessary to provide its services and improve the user experience.',
      name: 'dataCollectionDescription',
      desc: '',
      args: [],
    );
  }

  /// `Data Usage`
  String get dataUsageTitle {
    return Intl.message(
      'Data Usage',
      name: 'dataUsageTitle',
      desc: '',
      args: [],
    );
  }

  /// `We use data to provide expense management and tracking services and improve application performance.`
  String get dataUsageDescription {
    return Intl.message(
      'We use data to provide expense management and tracking services and improve application performance.',
      name: 'dataUsageDescription',
      desc: '',
      args: [],
    );
  }

  /// `Data Protection`
  String get dataProtectionTitle {
    return Intl.message(
      'Data Protection',
      name: 'dataProtectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `We take appropriate measures to protect users' data against unauthorized access or use.`
  String get dataProtectionDescription {
    return Intl.message(
      'We take appropriate measures to protect users\' data against unauthorized access or use.',
      name: 'dataProtectionDescription',
      desc: '',
      args: [],
    );
  }

  /// `Data Sharing`
  String get dataSharingTitle {
    return Intl.message(
      'Data Sharing',
      name: 'dataSharingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Users' data is not shared with third parties except when necessary to provide the service or comply with legal requirements.`
  String get dataSharingDescription {
    return Intl.message(
      'Users\' data is not shared with third parties except when necessary to provide the service or comply with legal requirements.',
      name: 'dataSharingDescription',
      desc: '',
      args: [],
    );
  }

  /// `User Rights`
  String get userRightsTitle {
    return Intl.message(
      'User Rights',
      name: 'userRightsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Users have the right to access, modify, or request deletion of their data according to the options available in the application.`
  String get userRightsDescription {
    return Intl.message(
      'Users have the right to access, modify, or request deletion of their data according to the options available in the application.',
      name: 'userRightsDescription',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy Updates`
  String get policyUpdatesTitle {
    return Intl.message(
      'Privacy Policy Updates',
      name: 'policyUpdatesTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Privacy Policy may be updated from time to time, and the latest update date will be displayed in the application.`
  String get policyUpdatesDescription {
    return Intl.message(
      'The Privacy Policy may be updated from time to time, and the latest update date will be displayed in the application.',
      name: 'policyUpdatesDescription',
      desc: '',
      args: [],
    );
  }

  /// `The password is too weak`
  String get weakPassword {
    return Intl.message(
      'The password is too weak',
      name: 'weakPassword',
      desc: '',
      args: [],
    );
  }

  /// `This email address is already in use`
  String get emailAlreadyInUse {
    return Intl.message(
      'This email address is already in use',
      name: 'emailAlreadyInUse',
      desc: '',
      args: [],
    );
  }

  /// `The email address is invalid`
  String get invalidEmail {
    return Intl.message(
      'The email address is invalid',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `An unexpected error occurred. Please try again`
  String get unknownError {
    return Intl.message(
      'An unexpected error occurred. Please try again',
      name: 'unknownError',
      desc: '',
      args: [],
    );
  }

  /// `Network request failed. Please check your internet connection and try again.`
  String get networkRequestFailed {
    return Intl.message(
      'Network request failed. Please check your internet connection and try again.',
      name: 'networkRequestFailed',
      desc: '',
      args: [],
    );
  }

  /// `No user found for this email address`
  String get userNotFound {
    return Intl.message(
      'No user found for this email address',
      name: 'userNotFound',
      desc: '',
      args: [],
    );
  }

  /// `The password is incorrect`
  String get wrongPassword {
    return Intl.message(
      'The password is incorrect',
      name: 'wrongPassword',
      desc: '',
      args: [],
    );
  }

  /// `Account created successfully`
  String get accountCreatedSuccessfully {
    return Intl.message(
      'Account created successfully',
      name: 'accountCreatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Logged in successfully`
  String get loginSuccessfully {
    return Intl.message(
      'Logged in successfully',
      name: 'loginSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Google Sign-In was cancelled`
  String get googleSignInCancelled {
    return Intl.message(
      'Google Sign-In was cancelled',
      name: 'googleSignInCancelled',
      desc: '',
      args: [],
    );
  }

  /// `Welcome`
  String get welcome {
    return Intl.message('Welcome', name: 'welcome', desc: '', args: []);
  }

  /// `Categories`
  String get categories {
    return Intl.message('Categories', name: 'categories', desc: '', args: []);
  }

  /// `See All`
  String get seeAll {
    return Intl.message('See All', name: 'seeAll', desc: '', args: []);
  }

  /// `Latest Transactions`
  String get latestTransactions {
    return Intl.message(
      'Latest Transactions',
      name: 'latestTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Food & Drinks`
  String get foodAndDrinks {
    return Intl.message(
      'Food & Drinks',
      name: 'foodAndDrinks',
      desc: '',
      args: [],
    );
  }

  /// `Bills`
  String get bills {
    return Intl.message('Bills', name: 'bills', desc: '', args: []);
  }

  /// `Transportation`
  String get transportation {
    return Intl.message(
      'Transportation',
      name: 'transportation',
      desc: '',
      args: [],
    );
  }

  /// `Shopping`
  String get shopping {
    return Intl.message('Shopping', name: 'shopping', desc: '', args: []);
  }

  /// `Health`
  String get health {
    return Intl.message('Health', name: 'health', desc: '', args: []);
  }

  /// `Entertainment`
  String get entertainment {
    return Intl.message(
      'Entertainment',
      name: 'entertainment',
      desc: '',
      args: [],
    );
  }

  /// `Education`
  String get education {
    return Intl.message('Education', name: 'education', desc: '', args: []);
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `Salary`
  String get salary {
    return Intl.message('Salary', name: 'salary', desc: '', args: []);
  }

  /// `Remaining balance`
  String get remainingBalance {
    return Intl.message(
      'Remaining balance',
      name: 'remainingBalance',
      desc: '',
      args: [],
    );
  }

  /// `Total income`
  String get totalIncome {
    return Intl.message(
      'Total income',
      name: 'totalIncome',
      desc: '',
      args: [],
    );
  }

  /// `Expenses`
  String get totalExpenses {
    return Intl.message('Expenses', name: 'totalExpenses', desc: '', args: []);
  }

  /// `You spent {percent}% of your income`
  String spentPercentOfIncome(Object percent) {
    return Intl.message(
      'You spent $percent% of your income',
      name: 'spentPercentOfIncome',
      desc: '',
      args: [percent],
    );
  }

  /// `Remaining {percent}%`
  String remainingPercent(Object percent) {
    return Intl.message(
      'Remaining $percent%',
      name: 'remainingPercent',
      desc: '',
      args: [percent],
    );
  }

  /// `Updated Just Now`
  String get updatedJustNow {
    return Intl.message(
      'Updated Just Now',
      name: 'updatedJustNow',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Transactions`
  String get transactions {
    return Intl.message(
      'Transactions',
      name: 'transactions',
      desc: '',
      args: [],
    );
  }

  /// `Statistics`
  String get statistics {
    return Intl.message('Statistics', name: 'statistics', desc: '', args: []);
  }

  /// `My Account`
  String get account {
    return Intl.message('My Account', name: 'account', desc: '', args: []);
  }

  /// `No transactions this month`
  String get noTransactionsThisMonth {
    return Intl.message(
      'No transactions this month',
      name: 'noTransactionsThisMonth',
      desc: '',
      args: [],
    );
  }

  /// `Tap + to add your first transaction`
  String get addFirstTransactionHint {
    return Intl.message(
      'Tap + to add your first transaction',
      name: 'addFirstTransactionHint',
      desc: '',
      args: [],
    );
  }

  /// `Add Transaction`
  String get addTransaction {
    return Intl.message(
      'Add Transaction',
      name: 'addTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Save Transaction`
  String get saveTransaction {
    return Intl.message(
      'Save Transaction',
      name: 'saveTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Income`
  String get income {
    return Intl.message('Income', name: 'income', desc: '', args: []);
  }

  /// `Expense`
  String get expense {
    return Intl.message('Expense', name: 'expense', desc: '', args: []);
  }

  /// `Delete`
  String get backspace {
    return Intl.message('Delete', name: 'backspace', desc: '', args: []);
  }

  /// `Category`
  String get category {
    return Intl.message('Category', name: 'category', desc: '', args: []);
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Add a note (optional)...`
  String get addNoteHint {
    return Intl.message(
      'Add a note (optional)...',
      name: 'addNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today {
    return Intl.message('Today', name: 'today', desc: '', args: []);
  }

  /// `Yesterday`
  String get yesterday {
    return Intl.message('Yesterday', name: 'yesterday', desc: '', args: []);
  }

  /// `Food & drinks`
  String get categoryFood {
    return Intl.message(
      'Food & drinks',
      name: 'categoryFood',
      desc: '',
      args: [],
    );
  }

  /// `Transport`
  String get categoryTransport {
    return Intl.message(
      'Transport',
      name: 'categoryTransport',
      desc: '',
      args: [],
    );
  }

  /// `Bills`
  String get categoryBills {
    return Intl.message('Bills', name: 'categoryBills', desc: '', args: []);
  }

  /// `Shopping`
  String get categoryShopping {
    return Intl.message(
      'Shopping',
      name: 'categoryShopping',
      desc: '',
      args: [],
    );
  }

  /// `Health`
  String get categoryHealth {
    return Intl.message('Health', name: 'categoryHealth', desc: '', args: []);
  }

  /// `Entertainment`
  String get categoryEntertainment {
    return Intl.message(
      'Entertainment',
      name: 'categoryEntertainment',
      desc: '',
      args: [],
    );
  }

  /// `Education`
  String get categoryEducation {
    return Intl.message(
      'Education',
      name: 'categoryEducation',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get categoryOther {
    return Intl.message('Other', name: 'categoryOther', desc: '', args: []);
  }

  /// `No New Notifications`
  String get noNewNotifications {
    return Intl.message(
      'No New Notifications',
      name: 'noNewNotifications',
      desc: '',
      args: [],
    );
  }

  /// `We'll notify you as soon as new alerts or financial summaries arrive.`
  String get noNewNotificationsHint {
    return Intl.message(
      'We\'ll notify you as soon as new alerts or financial summaries arrive.',
      name: 'noNewNotificationsHint',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Log Out`
  String get logout {
    return Intl.message('Log Out', name: 'logout', desc: '', args: []);
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get contactUs {
    return Intl.message('Contact Us', name: 'contactUs', desc: '', args: []);
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Backup & Sync`
  String get backupAndSync {
    return Intl.message(
      'Backup & Sync',
      name: 'backupAndSync',
      desc: '',
      args: [],
    );
  }

  /// `Manage Categories`
  String get manageCategories {
    return Intl.message(
      'Manage Categories',
      name: 'manageCategories',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get theme {
    return Intl.message('Appearance', name: 'theme', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `About App`
  String get aboutApp {
    return Intl.message('About App', name: 'aboutApp', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Log Out`
  String get logoutConfirmTitle {
    return Intl.message(
      'Log Out',
      name: 'logoutConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out?`
  String get logoutConfirmMessage {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'logoutConfirmMessage',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `System`
  String get systemTheme {
    return Intl.message('System', name: 'systemTheme', desc: '', args: []);
  }

  /// `Light`
  String get lightTheme {
    return Intl.message('Light', name: 'lightTheme', desc: '', args: []);
  }

  /// `Dark`
  String get darkTheme {
    return Intl.message('Dark', name: 'darkTheme', desc: '', args: []);
  }

  /// `Choose Appearance`
  String get chooseTheme {
    return Intl.message(
      'Choose Appearance',
      name: 'chooseTheme',
      desc: '',
      args: [],
    );
  }

  /// `Choose Language`
  String get chooseLanguage {
    return Intl.message(
      'Choose Language',
      name: 'chooseLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Please sign in again to verify your identity before deleting your account.`
  String get recentLoginRequired {
    return Intl.message(
      'Please sign in again to verify your identity before deleting your account.',
      name: 'recentLoginRequired',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account? This action cannot be undone.`
  String get deleteAccountConfirmation {
    return Intl.message(
      'Are you sure you want to delete your account? This action cannot be undone.',
      name: 'deleteAccountConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Verify your identity`
  String get verifyYourIdentity {
    return Intl.message(
      'Verify your identity',
      name: 'verifyYourIdentity',
      desc: '',
      args: [],
    );
  }

  /// `Please sign in again before deleting your account.`
  String get reauthenticationMessage {
    return Intl.message(
      'Please sign in again before deleting your account.',
      name: 'reauthenticationMessage',
      desc: '',
      args: [],
    );
  }

  /// `Continue with password`
  String get continueWithPassword {
    return Intl.message(
      'Continue with password',
      name: 'continueWithPassword',
      desc: '',
      args: [],
    );
  }

  /// `No supported sign-in method was found.`
  String get noSupportedSignInMethod {
    return Intl.message(
      'No supported sign-in method was found.',
      name: 'noSupportedSignInMethod',
      desc: '',
      args: [],
    );
  }

  /// `Account deleted successfully`
  String get accountDeletedSuccessfully {
    return Intl.message(
      'Account deleted successfully',
      name: 'accountDeletedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Logged out successfully`
  String get logoutSuccessfully {
    return Intl.message(
      'Logged out successfully',
      name: 'logoutSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Transaction Details`
  String get transactionDetails {
    return Intl.message(
      'Transaction Details',
      name: 'transactionDetails',
      desc: '',
      args: [],
    );
  }

  /// `Time`
  String get time {
    return Intl.message('Time', name: 'time', desc: '', args: []);
  }

  /// `Note`
  String get note {
    return Intl.message('Note', name: 'note', desc: '', args: []);
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Success`
  String get success {
    return Intl.message('Success', name: 'success', desc: '', args: []);
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
