// Конфигурационные константы для приложения Chef Note (демонстрационный проект)
// Для production используйте переменные окружения или безопасный метод конфигурации

class AppConfig {
  // OneSignal App ID (демонстрационный - замените на свой для сборки)
  // В production загружайте из переменной окружения:
  // const onesignalAppId = String.fromEnvironment('ONESIGNAL_APP_ID');
  static const String onesignalAppId = 'a74e168c-8442-454e-b45c-ecf67e9f0e7a';

  // Политика конфиденциальности и условия использования
  static const String privacyPolicyUrl =
      'https://doc-hosting.flycricket.io/my-chef-note-recipe-trace-privacy-policy/e2ee84ee-938c-4d16-bc59-30208b429608/privacy';

  static const String termsOfUseUrl =
      'https://doc-hosting.flycricket.io/my-chef-note-recipe-trace-terms-of-use/229d8aa1-5596-4b32-afca-8d45fe5f1776/terms';

  // Версия приложения
  static const String appVersion = '1.0.0';

  // Максимальное количество изображений на запись
  static const int maxImagesPerRecord = 4;

  // Имя базы данных
  static const String hiveBoxName = 'attempt_models';
}
