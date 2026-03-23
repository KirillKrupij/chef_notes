import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/assets.dart';
import '../../../data/styles.dart';
import '../../../main.dart';
import '../../widgets/buttons/click_area.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CHEFNAppController appController = context.watch<CHEFNAppController>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(chnokDefaultPadding),
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: chnokLightCardColor,
                borderRadius: BorderRadius.all(Radius.circular(26)),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: chnokDefaultPadding,
              ),
              child: Column(
                children: [
                  _Item(
                    name: 'Notifications',
                    onTap: () async {
                      SharedPreferences preferences =
                          await SharedPreferences.getInstance();

                      preferences.setBool('chefNNots', !appController.notifyOn);
                      chefNAppController.sink.add(
                        appController.copyWith(
                          notifyOn: !appController.notifyOn,
                        ),
                      );
                    },
                    child: CupertinoSwitch(
                      value: appController.notifyOn,
                      onChanged: (value) async {
                        SharedPreferences preferences =
                            await SharedPreferences.getInstance();

                        preferences.setBool(
                          'chefNNots',
                          !appController.notifyOn,
                        );
                        chefNAppController.sink.add(
                          appController.copyWith(
                            notifyOn: !appController.notifyOn,
                          ),
                        );
                      },
                    ),
                  ),

                  const _Item(name: 'Support Form', onTap: chefNSupport),
                  const _Item(name: 'Privacy Policy', onTap: chefNPrivacy),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  final Widget? child;

  const _Item({required this.name, required this.onTap, this.child});

  @override
  Widget build(BuildContext context) {
    return CHNOClickArea(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: child == null
            ? const BoxDecoration(border: cnhokBorder)
            : null,
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            child ?? SvgPicture.asset(CHNODAssetIcons.arrowRight),
          ],
        ),
      ),
    );
  }
}
