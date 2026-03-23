// Configuration constants for Chef Note App
// For production, use environment variables or a secure configuration method

class AppConfig {
  // OneSignal App ID
  // In production, load from environment variable:
  // const onesignalAppId = String.fromEnvironment('ONESIGNAL_APP_ID');
  static const String onesignalAppId = 'a74e168c-8442-454e-b45c-ecf67e9f0e7a';

  // Privacy policy and terms URLs
  static const String privacyPolicyUrl =
      'https://doc-hosting.flycricket.io/my-chef-note-recipe-trace-privacy-policy/e2ee84ee-938c-4d16-bc59-30208b429608/privacy';

  static const String termsOfUseUrl =
      'https://doc-hosting.flycricket.io/my-chef-note-recipe-trace-terms-of-use/229d8aa1-5596-4b32-afca-8d45fe5f1776/terms';

  static const String supportFormUrl = 'https://tally.so/r/LZPRAv';

  // App version
  static const String appVersion = '1.0.0';

  // Max images per recipe
  static const int maxImagesPerRecipe = 4;

  // Database name
  static const String hiveBoxName = 'attempt_models';
}
