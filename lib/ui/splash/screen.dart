import 'package:chef_note_1516/data/assets.dart';
import 'package:chef_note_1516/data/styles.dart';
import 'package:chef_note_1516/main.dart';
import 'package:chef_note_1516/ui/screens/welcome/screen.dart';
import 'package:chef_note_1516/ui/widgets/background.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final navigatorContext = context;
      () async {
        CHEFNAppController appController = navigatorContext
            .read<CHEFNAppController>();

        SharedPreferences preferences = await SharedPreferences.getInstance();

        chefNAppController.sink.add(
          appController.copyWith(
            notifyOn: preferences.getBool('chefNNots') ?? true,
            currency: preferences.getInt('currency') ?? 0,
          ),
        );

        if (!navigatorContext.mounted) return;
        Navigator.pushReplacement(
          navigatorContext,
          CupertinoPageRoute(
            builder: (context) => const WelcomeScreen(),
          ),
        );
      }();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      color: chnokLightBackgroundColor,
      theme: ThemeData(brightness: Brightness.dark),
      builder: (context, child) {
        return Scaffold(
          backgroundColor: chnokLightBackgroundColor,
          body: Stack(
            children: [
              const CHNODBackgroundImage(src: CHNODAssetImages.splash),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(
                    chnokDefaultPadding * 1.5,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(CHNODAssetImages.appName, scale: 3),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
