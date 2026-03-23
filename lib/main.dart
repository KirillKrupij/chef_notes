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

chefNPrivacy() {
  launchUrl(
    Uri.parse(
      'https://doc-hosting.flycricket.io/my-chef-note-recipe-trace-privacy-policy/e2ee84ee-938c-4d16-bc59-30208b429608/privacy',
    ),
  );
}

chefNTerms() {
  launchUrl(
    Uri.parse(
      'https://doc-hosting.flycricket.io/my-chef-note-recipe-trace-terms-of-use/229d8aa1-5596-4b32-afca-8d45fe5f1776/terms',
    ),
  );
}

chefNSupport() {
  launchUrl(
    Uri.parse(
      'https://tally.so/r/LZPRAv',
    ),
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(statusBarBrightness: Brightness.dark),
  );
  await Hive.initFlutter();
  await chefNdbController.initDB();

  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);

  OneSignal.initialize("a74e168c-8442-454e-b45c-ecf67e9f0e7a");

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
