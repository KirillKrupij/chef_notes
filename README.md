# Chef Note - Recipe Tracking App (Demo Project)

<div align="center">
  <img src="assets/images/app_name.png" alt="Chef Note Logo" width="200"/>
  
  [![Flutter](https://img.shields.io/badge/Flutter-3.22+-blue.svg)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.9+-blue.svg)](https://dart.dev)
  [![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
  [![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey.svg)](https://flutter.dev)

  *A demonstration Flutter application for tracking culinary experiments and recipes*
</div>

## ⚠️ Project Status: Demonstration Only

**This project is published exclusively for demonstration purposes as part of a developer portfolio.** It showcases Flutter development skills, architecture patterns, and best practices but is not actively maintained as a production application.

### Key Points:
- **🎯 Purpose**: Demonstrates Flutter development capabilities for potential employers and collaborators
- **📱 Functionality**: Fully functional recipe tracking app with camera integration, local storage, and statistics
- **🔒 Security**: Sensitive credentials have been removed - use your own for building
- **🚫 Not for Production**: This codebase is not intended for production deployment
- **📚 Learning Resource**: Can be used as a reference for Flutter architecture and implementation

> **Note**: This repository contains example configuration files only. You must provide your own API keys, signing certificates, and other sensitive data to build and run the application.

## 📱 Overview

**Demonstration Project**: This application is a showcase of Flutter development skills, featuring a complete mobile app with local storage, camera integration, reactive state management, and modern UI design. It serves as a portfolio piece to demonstrate architectural patterns and implementation best practices.

**Original Concept**: Chef Note is designed as a mobile application that helps food enthusiasts and professional chefs document their culinary creations. Capture recipes with photos, organize by categories, and track your cooking journey with detailed statistics.

**Disclaimer**: This repository is shared for educational and demonstration purposes only. The app is not published on app stores and is not actively maintained as a production application.

### Key Features
- **📸 Photo Documentation**: Add up to 4 photos per recipe with camera or gallery
- **🏷️ Smart Categorization**: 20+ food categories (soups, desserts, vegan, BBQ, etc.)
- **🔍 Advanced Filtering**: Filter by categories and sort by date
- **📊 Statistics Dashboard**: Track your cooking habits with weekly/monthly averages
- **🔔 Notifications**: Reminders to document your culinary experiments
- **🌐 Privacy & Support**: Built-in privacy policy and support form

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev/) 3.22+
- **Language**: [Dart](https://dart.dev/) 3.9+
- **State Management**: [Provider](https://pub.dev/packages/provider) + Custom Reactive Controllers
- **Local Database**: [Hive](https://pub.dev/packages/hive) (NoSQL, fast local storage)
- **UI Components**: Custom widgets with [flutter_svg](https://pub.dev/packages/flutter_svg)
- **Image Picker**: [image_picker](https://pub.dev/packages/image_picker) for camera/gallery
- **Push Notifications**: [OneSignal](https://pub.dev/packages/onesignal_flutter)
- **Date Formatting**: [intl](https://pub.dev/packages/intl)

## 🏗️ Architecture

The app follows a clean, layered architecture:

```
lib/
├── models/           # Data models (AttemptModel, AttemptCategory)
├── services/         # Business logic & controllers
│   ├── db/          # Database operations (Hive)
│   └── value_controller.dart # Reactive state management
├── ui/               # Presentation layer
│   ├── screens/     # Full screens (home, stats, settings)
│   └── widgets/     # Reusable UI components
└── data/            # Constants, styles, assets
```

### Key Design Patterns
- **Reactive Programming**: Custom `CHNODValueController` for stream-based state
- **Repository Pattern**: Abstract database operations in `CHNODBBoxController`
- **Widget Composition**: Small, reusable widgets with single responsibility
- **Provider**: For app-wide state (notification settings)

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.22 or higher
- Dart 3.9 or higher
- Android Studio / Xcode (for emulators)
- OneSignal account (for push notifications - optional)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/chef-note.git
   cd chef-note
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Configure signing (for release builds)**
   - Copy `android/key.properties.example` to `android/key.properties`
   - Update with your own keystore information
   - Generate a keystore if needed:
     ```bash
     keytool -genkey -v -keystore upload-keystore.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000
     ```

5. **Configure OneSignal (optional)**
   - Create a OneSignal account at [onesignal.com](https://onesignal.com)
   - Replace the OneSignal App ID in `lib/main.dart` with your own
   - Or use environment variables (recommended for production)

6. **Run the app**
   ```bash
   flutter run
   ```

## 📸 Screenshots

| Home Screen | Create Recipe | Recipe Details | Statistics |
|-------------|---------------|----------------|------------|
| ![Home](screenshots/home.png) | ![Create](screenshots/create.png) | ![Details](screenshots/details.png) | ![Stats](screenshots/stats.png) |

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

The project includes:
- Unit tests for models and services
- Widget tests for UI components
- Integration tests for critical user flows

## 🔧 Building for Production

### Android
```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 📁 Project Structure Highlights

### Database Layer
- Uses Hive for fast, type-safe local storage
- Automatic serialization with `@HiveType` annotations
- Stream-based updates for reactive UI

### State Management
- Custom `CHNODValueController` provides reactive state
- Combines with `StreamBuilder` for efficient rebuilds
- Provider for app-level configuration

### UI Components
- **CHNODImageInput**: Custom image picker with camera/gallery options
- **CHNODCategoryInput**: Visual category selector with icons
- **CHNODTextInput**: Custom styled text fields
- **Pull-down menus**: Contextual actions with smooth animations

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Icons from [Flaticon](https://www.flaticon.com/)
- Fonts: SF Pro Display (Apple)
- UI inspiration from iOS design guidelines
- The Flutter community for amazing packages

## 📞 Contact

For questions or feedback:
- Open an issue on GitHub
- Use the in-app support form
- Email: your.email@example.com

---

<div align="center">
  Made with ❤️ using Flutter
</div>

---

## 🎯 Portfolio Context

This project is part of a developer portfolio demonstrating:

### Technical Skills Showcased:
- **Flutter Development**: Complete cross-platform mobile application
- **State Management**: Custom reactive controllers + Provider pattern
- **Local Storage**: Hive database with type-safe models
- **UI/UX Design**: Custom widgets, SVG icons, responsive layouts
- **Camera Integration**: Image picking from camera/gallery with error handling
- **Architecture**: Clean separation of concerns (models, services, UI)

### Development Practices:
- **Code Quality**: Static analysis (flutter analyze) with zero warnings
- **Dependency Management**: Updated to latest stable versions
- **Security**: Sensitive data removed, configuration templates provided
- **Error Handling**: Comprehensive try-catch blocks with user feedback
- **Documentation**: Complete README with setup instructions

### Purpose in Portfolio:
- Demonstrates ability to build production-ready applications
- Shows understanding of Flutter ecosystem and best practices
- Provides code samples for architectural patterns
- Serves as a reference for potential employers and collaborators

**Note to Recruiters**: This project is intentionally shared as a demonstration of development capabilities. It is not a commercial product but rather a showcase of technical skills and implementation quality.

---

# Chef Note - Приложение для отслеживания рецептов (Русская версия)

## 📱 Обзор

Chef Note - мобильное приложение, которое помогает любителям кулинарии и профессиональным поварам документировать свои кулинарные творения. Записывайте рецепты с фотографиями, организуйте по категориям и отслеживайте свой кулинарный путь с подробной статистикой.

### Основные возможности
- **📸 Фотодокументация**: Добавляйте до 4 фотографий на рецепт (камера или галерея)
- **🏷️ Умная категоризация**: 20+ категорий еды (супы, десерты, веган, BBQ и др.)
- **🔍 Расширенная фильтрация**: Фильтр по категориям и сортировка по дате
- **📊 Статистика**: Отслеживайте свои кулинарные привычки с еженедельными/ежемесячными средними
- **🔔 Уведомления**: Напоминания о документации ваших кулинарных экспериментов
- **🌐 Конфиденциальность и поддержка**: Встроенная политика конфиденциальности и форма поддержки

## 🛠️ Технологический стек

- **Фреймворк**: [Flutter](https://flutter.dev/) 3.22+
- **Язык**: [Dart](https://dart.dev/) 3.9+
- **Управление состоянием**: [Provider](https://pub.dev/packages/provider) + Кастомные реактивные контроллеры
- **Локальная база данных**: [Hive](https://pub.dev/packages/hive) (NoSQL, быстрое локальное хранилище)
- **UI компоненты**: Кастомные виджеты с [flutter_svg](https://pub.dev/packages/flutter_svg)
- **Выбор изображений**: [image_picker](https://pub.dev/packages/image_picker) для камеры/галереи
- **Push-уведомления**: [OneSignal](https://pub.dev/packages/onesignal_flutter)
- **Форматирование дат**: [intl](https://pub.dev/packages/intl)

## 🚀 Быстрый старт

### Установка

1. **Клонируйте репозиторий**
   ```bash
   git clone https://github.com/yourusername/chef-note.git
   cd chef-note
   ```

2. **Установите зависимости**
   ```bash
   flutter pub get
   ```

3. **Сгенерируйте адаптеры Hive**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Запустите приложение**
   ```bash
   flutter run
   ```

## 📄 Лицензия

Этот проект лицензирован под лицензией MIT - подробности в файле [LICENSE](LICENSE).

---

<div align="center">
  Сделано с ❤️ на Flutter
</div>
