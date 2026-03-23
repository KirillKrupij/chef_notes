import 'dart:typed_data';
import 'dart:ui';

import 'package:chef_note_1516/data/assets.dart';
import 'package:chef_note_1516/data/styles.dart';
import 'package:chef_note_1516/main.dart';
import 'package:chef_note_1516/models/attempt.dart';
import 'package:chef_note_1516/ui/screens/home/create.dart';
import 'package:chef_note_1516/ui/widgets/buttons/click_area.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:pull_down_button/pull_down_button.dart';

import '../../../services/value_controller.dart';

class ShowAttemptScreen extends StatefulWidget {
  final AttemptModel model;

  const ShowAttemptScreen({super.key, required this.model});

  @override
  State<ShowAttemptScreen> createState() => _ShowAttemptScreenState();
}

class _ShowAttemptScreenState extends State<ShowAttemptScreen> {
  late CHNODValueController<int> indexController;

  @override
  void initState() {
    indexController = CHNODValueController(0);
    super.initState();
  }

  @override
  void dispose() {
    indexController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CHNOClickArea(
          onTap: () => Navigator.pop(context),
          child: Center(child: SvgPicture.asset(CHNODAssetIcons.back)),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: chnokDefaultPadding),
            child: PullDownButton(
              routeTheme: const PullDownMenuRouteTheme(
                backgroundColor: chnokLightBackgroundColor,
                borderRadius: chnokLargeBorderRadius,
                width: 200,
              ),
              itemBuilder: (context) {
                return [
                  PullDownMenuHeader(
                    title: 'Edit',
                    onTap: () {
                      Navigator.pop(context);
                      CreateAttemptScreen.show(
                        context: context,
                        model: widget.model,
                      );
                    },
                    leadingBuilder: (context, constraints) {
                      return SvgPicture.asset(CHNODAssetIcons.edit);
                    },
                  ),
                  PullDownMenuHeader(
                    title: 'Delete',
                    itemTheme: const PullDownMenuItemTheme(
                      textStyle: TextStyle(
                        color: Color.fromRGBO(255, 56, 60, 1),
                      ),
                    ),
                    onTap: () =>
                        _DDelete.show(context: context, id: widget.model.id),
                    leadingBuilder: (context, constraints) {
                      return SvgPicture.asset(CHNODAssetIcons.delete);
                    },
                  ),
                ];
              },
              buttonBuilder: (context, showMenu) {
                return CHNOClickArea(
                  onTap: showMenu,
                  child: SvgPicture.asset(CHNODAssetIcons.more),
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(chnokDefaultPadding * 0.75),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    ClipRRect(
                      borderRadius: chnokSmallBorderRadius,
                      child: PageView.builder(
                        itemCount: widget.model.images.length,
                        onPageChanged: (value) {
                          indexController.value = value;
                        },
                        itemBuilder: (context, index) {
                          Uint8List image = widget.model.images[index];

                          return Image.memory(image, fit: BoxFit.cover);
                        },
                      ),
                    ),
                    Positioned(
                      bottom: chnokDefaultPadding,
                      child: CHNODValueBuilder(
                        controller: indexController,
                        builder: (context, value) {
                          return Wrap(
                            spacing: chnokDefaultPadding / 2,
                            children: List.generate(
                              widget.model.images.length,
                              (index) {
                                bool isSelected = value == index;

                                return Opacity(
                                  opacity: isSelected ? 1 : 0.3,
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: chnokWhiteText,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: chnokDefaultPadding),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: chnokDefaultPadding / 4,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.model.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: chnokDefaultPadding * 0.75),
                    Text(
                      widget.model.category.fullName,
                      style: const TextStyle(
                        fontSize: 17,
                        color: chnokAccentColor,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: chnokDefaultPadding),
                    Text(
                      widget.model.desc,
                      style: const TextStyle(
                        fontSize: 20,
                        height: 1.2,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: chnokDefaultPadding),
                    Text(
                      DateFormat('d MMMM yyyy').format(widget.model.createdAt),
                      style: const TextStyle(
                        fontSize: 14,
                        color: chnokGreyColor,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DDelete extends StatelessWidget {
  final String id;

  const _DDelete({required this.id});

  static void show({
    required BuildContext context,
    required String id,
  }) {
    showDialog(
      context: context,
      useSafeArea: false,
      barrierColor: Colors.transparent,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(chnokDefaultPadding),
            child: Center(
              child: Material(
                color: Colors.transparent,
                child: _DDelete(id: id),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(34)),
        boxShadow: chnokBoxShadow,
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(34)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            decoration: const BoxDecoration(
              color: Color.fromRGBO(255, 255, 255, 0.9),
              borderRadius: BorderRadius.all(Radius.circular(34)),
            ),
            padding: const EdgeInsets.all(chnokLargeDefaultPadding * 0.75),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(
                    chnokDefaultPadding / 2,
                  ).copyWith(bottom: chnokDefaultPadding),
                  child: const Column(
                    children: [
                      Text(
                        'Sure you want\nto delete this Attempt?',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          height: 22 / 17,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: chnokDefaultPadding / 4),
                      Text(
                        'This action cannot be undone.',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          height: 22 / 17,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: chnokLargeDefaultPadding / 2),
                Row(
                  children: [
                    Expanded(
                      child: CHNOClickArea(
                        onTap: () {
                          int indexModel = chefNdbController
                              .attemptModelController
                              .getModels()
                              .indexWhere((element) => element.id == id);
                          chefNdbController.attemptModelController.deleteModel(
                            indexModel,
                          );
                          while (Navigator.canPop(context)) {
                            Navigator.pop(context);
                          }
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color.fromRGBO(255, 59, 48, 0.1),
                            borderRadius: BorderRadius.all(
                              Radius.circular(100),
                            ),
                          ),
                          height: 48,
                          child: const Center(
                            child: Text(
                              'Delete',
                              style: TextStyle(
                                fontSize: 17,
                                color: Color.fromRGBO(255, 59, 48, 1),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: chnokDefaultPadding / 2),
                    Expanded(
                      child: CHNOClickArea(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: chnokAccentColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(100),
                            ),
                          ),
                          height: 48,
                          child: const Center(
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 17,
                                color: chnokWhiteText,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
