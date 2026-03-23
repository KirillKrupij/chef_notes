import 'dart:async';
import 'package:chef_note_1516/ui/splash/screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'data/styles.dart';
import 'services/db/db_controller.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'config.dart';

void chefNPrivacy() {
  launchUrl(Uri.parse(AppConfig.privacyPolicyUrl));
}

void chefNTerms() {
  launchUrl(Uri.parse(AppConfig.termsOfUseUrl));
}

void chefNSupport() {
  launchUrl(Uri.parse(AppConfig.supportFormUrl));
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(statusBarBrightness: Brightness.dark),
  );
  await Hive.initFlutter();
  await chefNdbController.initDB();

  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);

  OneSignal.initialize(AppConfig.onesignalAppId);

  OneSignal.Notifications.requestPermission(false);

  runApp(const MyApp());
}

CHNODBController chefNdbController = CHNODBController();

final StreamController<CHEFNAppController> chefNAppController =
    StreamController.broadcast();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static final navKey = GlobalKey<NavigatorState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return StreamProvider<CHEFNAppController>(
      create: (context) {
        return chefNAppController.stream;
      },
      initialData: CHEFNAppController(
        notifyOn: false,
        currency: 0,
      ),
      builder: (context, _) {
        return KeyboardDismissOnTap(
          child: MaterialApp(
            navigatorKey: MyApp.navKey,
            debugShowCheckedModeBanner: false,
            theme: CNHOAppTheme.lightTheme,

            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: const TextScaler.linear(1.0),
                  boldText: false,
                ),
                child: child!,
              );
            },
            home: const SplashScreen(),
          ),
        );
      },
    );
  }
}

class CHEFNAppController {
  final bool notifyOn;
  final int currency;

  CHEFNAppController copyWith({
    bool? notifyOn,
    int? currency,
  }) {
    return CHEFNAppController(
      notifyOn: notifyOn ?? this.notifyOn,
      currency: currency ?? this.currency,
    );
  }

  CHEFNAppController({
    required this.notifyOn,
    required this.currency,
  });
}
