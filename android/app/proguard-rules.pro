# Flutter/Dart specific ProGuard rules

# Keep Flutter engine
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Keep Hive generated adapters
-keep class ** extends com.google.protobuf.GeneratedMessageLite { *; }

# Keep OneSignal
-keep class com.onesignal.** { *; }

# Suppress warnings for missing Play Core classes (used by Flutter deferred components)
-dontwarn com.google.android.play.core.splitcompat.**
-dontwarn com.google.android.play.core.splitinstall.**
-dontwarn com.google.android.play.core.tasks.**
