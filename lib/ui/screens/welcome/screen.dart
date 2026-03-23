import 'package:chef_note_1516/main.dart';
import 'package:chef_note_1516/ui/screens/app/app.dart';
import 'package:chef_note_1516/ui/widgets/buttons/continue.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../data/assets.dart';
import '../../../data/styles.dart';
import '../../widgets/background.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CHNODBackgroundImage(src: CHNODAssetImages.splash),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(chnokDefaultPadding * 1.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(CHNODAssetImages.appName, scale: 3),
                  Column(
                    children: [
                      CNHODContinueButton(
                        onTap: () => Navigator.pushReplacement(
                          context,
                          CupertinoPageRoute(
                            builder: (context) => const AppScreen(),
                          ),
                        ),
                        name: 'Continue',
                        type: CNHODContinueButtonColorType.white,
                      ),
                      const SizedBox(height: chnokDefaultPadding / 2),
                      const Row(
                        children: [
                          Expanded(
                            child: CNHODContinueButton(
                              onTap: chefNSupport,
                              name: 'Support Form',
                              fontWeight: FontWeight.w500,
                              type: CNHODContinueButtonColorType.light,
                            ),
                          ),
                          SizedBox(width: chnokDefaultPadding / 2),
                          Expanded(
                            child: CNHODContinueButton(
                              onTap: chefNPrivacy,
                              name: 'Privacy Policy',
                              fontWeight: FontWeight.w500,
                              type: CNHODContinueButtonColorType.light,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
