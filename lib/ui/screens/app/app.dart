import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../data/styles.dart';
import '../../widgets/buttons/click_area.dart';
import '../home/screen.dart';
import '../settings/screen.dart';
import '../stats/screen.dart';
import 'app_bloc.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<NavigatorBloc>(
      create: (context) => NavigatorBloc(),
      dispose: (context, bloc) => bloc.dispose(),
      builder: (context, _) {
        NavigatorBloc bloc = context.read<NavigatorBloc>();
        return StreamBuilder<NavBarItem>(
          stream: bloc.itemStream,
          initialData: bloc.defaultItem,
          builder: (context, snapshot) {
            NavBarItem screenState = snapshot.data!;
            return Scaffold(
              body: Stack(
                children: [
                  Builder(
                    builder: (context) {
                      if (screenState == NavBarItem.settings) {
                        return const SettingsScreen();
                      } else if (screenState == NavBarItem.home) {
                        return const HomeScreen();
                      } else if (screenState == NavBarItem.stats) {
                        return const StatsScreen();
                      }
                      return const SizedBox();
                    },
                  ),

                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          bottom: chnokDefaultPadding / 4,
                        ),
                        child: ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(100),
                          ),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaY: 12, sigmaX: 12),
                            child: Container(
                              padding: const EdgeInsets.all(
                                chnokDefaultPadding / 4,
                              ),
                              decoration: const BoxDecoration(
                                color: Color.fromRGBO(245, 245, 245, 0.8),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(100),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: NavBarItem.values.map((e) {
                                  return _Item(
                                    item: e,
                                    isActive: screenState == e,
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Item extends StatelessWidget {
  final NavBarItem item;
  final bool isActive;

  const _Item({required this.item, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return CHNOClickArea(
      onTap: () {
        if (!isActive) {
          NavigatorBloc bloc = context.read<NavigatorBloc>();
          bloc.pickItem(item);
        }
      },
      child: Container(
        height: 54,
        width: 106,
        decoration: isActive
            ? const BoxDecoration(
                color: chnokWhiteText,
                borderRadius: BorderRadius.all(Radius.circular(100)),
              )
            : null,
        child: Center(
          child: SvgPicture.asset(
            item.iconSrc,
            colorFilter: ColorFilter.mode(
              isActive
                  ? chnokAccentColor
                  : const Color.fromRGBO(141, 141, 141, 1),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
