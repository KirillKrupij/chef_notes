import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pull_down_button/pull_down_button.dart';
import '../../data/assets.dart';
import '../../data/styles.dart';
import '../../services/value_controller.dart';
import 'buttons/click_area.dart';

class CHNODImageInput extends StatelessWidget {
  final CHNODValueController<List<Uint8List>> controller;

  const CHNODImageInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return CHNODValueBuilder(
      controller: controller,
      builder: (context, value) {
        return LayoutBuilder(
          builder: (context, constraints) {
            double width = (constraints.maxWidth - chnokDefaultPadding / 4) / 2;
            return Wrap(
              runSpacing: chnokDefaultPadding / 4,
              spacing: chnokDefaultPadding / 4,
              children: [
                ...List.generate(
                  value.length,
                  (index) {
                    Uint8List image = value[index];

                    return Container(
                      width: width,
                      height: 180,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: Image.memory(image).image,
                          fit: BoxFit.cover,
                        ),
                        borderRadius: chnokLargeBorderRadius,
                      ),
                      alignment: Alignment.topRight,
                      padding: const EdgeInsets.all(chnokDefaultPadding * 0.75),
                      child: CHNOClickArea(
                        onTap: () => controller.value = value..removeAt(index),
                        child: SvgPicture.asset(CHNODAssetIcons.removeImage),
                      ),
                    );
                  },
                ),

                if (value.length < 4)
                  PullDownButton(
                    routeTheme: const PullDownMenuRouteTheme(
                      backgroundColor: chnokLightBackgroundColor,
                      borderRadius: chnokLargeBorderRadius,
                      width: 247,
                    ),
                    itemBuilder: (context) {
                      return [
                        PullDownMenuHeader(
                          onTap: () {
                            final scaffoldContext = context;
                            () async {
                              try {
                                XFile? image = await ImagePicker().pickImage(
                                  source: ImageSource.camera,
                                );
                                if (image != null) {
                                  Uint8List imageData = await image
                                      .readAsBytes();
                                  controller.value = value..add(imageData);
                                }
                              } catch (e) {
                                if (!scaffoldContext.mounted) return;
                                ScaffoldMessenger.of(
                                  scaffoldContext,
                                ).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Failed to capture image: $e',
                                    ),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              }
                            }();
                          },
                          title: 'Take a Photo',
                          leadingBuilder: (context, constraints) {
                            return SvgPicture.asset(CHNODAssetIcons.camera);
                          },
                        ),
                        PullDownMenuHeader(
                          onTap: () {
                            final scaffoldContext = context;
                            () async {
                              try {
                                XFile? image = await ImagePicker().pickImage(
                                  source: ImageSource.gallery,
                                );
                                if (image != null) {
                                  Uint8List imageData = await image
                                      .readAsBytes();
                                  controller.value = value..add(imageData);
                                }
                              } catch (e) {
                                if (!scaffoldContext.mounted) return;
                                ScaffoldMessenger.of(
                                  scaffoldContext,
                                ).showSnackBar(
                                  SnackBar(
                                    content: Text('Failed to pick image: $e'),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              }
                            }();
                          },
                          title: 'Pick From a Library',
                          leadingBuilder: (context, constraints) {
                            return SvgPicture.asset(CHNODAssetIcons.gallery);
                          },
                        ),
                      ];
                    },
                    buttonBuilder: (context, showMenu) {
                      return CHNOClickArea(
                        onTap: showMenu,
                        child: Container(
                          width: value.length % 2 == 0
                              ? constraints.maxWidth
                              : width,
                          height: 180,
                          decoration: const BoxDecoration(
                            color: chnokLightCardColor,
                            borderRadius: chnokLargeBorderRadius,
                          ),
                          padding: const EdgeInsets.all(
                            chnokDefaultPadding * 1.5,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SvgPicture.asset(CHNODAssetIcons.addImage),
                              const Text(
                                'Add Image',
                                style: TextStyle(
                                  color: chnokAccentColor,
                                  fontSize: 17,
                                  height: 1,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            );
          },
        );
      },
    );
  }

  // void pickImage({required BuildContext context, required Uint8List? value}) {
  //   showCupertinoModalPopup<void>(
  //     context: context,
  //     builder: (BuildContext context) => CupertinoActionSheet(
  //       cancelButton: CupertinoActionSheetAction(
  //         isDefaultAction: true,
  //         onPressed: () {
  //           Navigator.pop(context);
  //         },
  //         child: const Text('Cancel'),
  //       ),
  //       actions: [
  //         CupertinoActionSheetAction(
  //           onPressed: () async {
  //             Navigator.pop(context);
  //             XFile? image = await ImagePicker().pickImage(
  //               source: ImageSource.camera,
  //             );
  //             if (image != null) {
  //               controller.value = await image.readAsBytes();
  //             }
  //           },
  //           child: const Center(child: Text('Camera')),
  //         ),
  //         CupertinoActionSheetAction(
  //           onPressed: () async {
  //             Navigator.pop(context);
  //             XFile? image = await ImagePicker().pickImage(
  //               source: ImageSource.gallery,
  //             );
  //             if (image != null) {
  //               controller.value = await image.readAsBytes();
  //             }
  //           },
  //           child: const Center(child: Text('Gallery')),
  //         ),
  //         if (value != null)
  //           CupertinoActionSheetAction(
  //             onPressed: () {
  //               controller.value = null;
  //               Navigator.pop(context);
  //             },
  //             isDestructiveAction: true,
  //             child: const Center(child: Text('Delete photo')),
  //           ),
  //       ],
  //     ),
  //   );
  // }
}
