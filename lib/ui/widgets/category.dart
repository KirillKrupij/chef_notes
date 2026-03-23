import 'package:chef_note_1516/data/assets.dart';
import 'package:chef_note_1516/data/styles.dart';
import 'package:chef_note_1516/models/attempt.dart';
import 'package:chef_note_1516/services/value_controller.dart';
import 'package:chef_note_1516/ui/widgets/buttons/click_area.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CHNODCategoryInput extends StatelessWidget {
  final CHNODValueController<AttemptCategory?> controller;

  const CHNODCategoryInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return CHNODValueBuilder(
      controller: controller,
      builder: (context, value) {
        return CHNOClickArea(
          onTap: () => _Show.show(context: context, controller: controller),
          child: Container(
            decoration: const BoxDecoration(
              color: chnokLightCardColor,
              borderRadius: chnokLargeBorderRadius,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: chnokDefaultPadding,
            ),
            height: 52,
            child: Row(
              children: [
                Expanded(
                  child: Opacity(
                    opacity: value == null ? 0.3 : 1,
                    child: Text(
                      value?.fullName ?? 'Dish Category',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                        height: 22 / 17,
                      ),
                    ),
                  ),
                ),
                SvgPicture.asset(CHNODAssetIcons.arrowRight),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Show extends StatelessWidget {
  final CHNODValueController<AttemptCategory?> controller;

  const _Show({required this.controller});

  static void show({
    required BuildContext context,
    required CHNODValueController<AttemptCategory?> controller,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      useSafeArea: true,
      builder: (context) {
        return SafeArea(
          bottom: false,
          child: ClipRRect(
            borderRadius: chnokScreenBorder,
            child: _Show(controller: controller),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        leading: CHNOClickArea(
          onTap: () => Navigator.pop(context),
          child: Center(child: SvgPicture.asset(CHNODAssetIcons.back)),
        ),
        title: const Text('Category'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: chnokDefaultPadding),
            child: CHNODValueBuilder(
              controller: controller,
              builder: (context, value) {
                if (value != null) {
                  return CHNOClickArea(
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(CHNODAssetIcons.check(true)),
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
        backgroundColor: Colors.transparent,
      ),
      body: CHNODValueBuilder(
        controller: controller,
        builder: (context, value) {
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: chnokDefaultPadding / 4,
              mainAxisSpacing: chnokDefaultPadding / 4,
              childAspectRatio: 86 / 136,
            ),
            padding: const EdgeInsets.all(chnokDefaultPadding / 2).copyWith(
              bottom:
                  MediaQuery.of(context).viewPadding.bottom +
                  chnokDefaultPadding / 2,
            ),
            itemCount: AttemptCategory.values.length,
            itemBuilder: (context, index) {
              AttemptCategory category = AttemptCategory.values[index];

              bool isSelected = category == value;

              return CHNOClickArea(
                onTap: () => controller.value = category,
                child: Container(
                  decoration: const BoxDecoration(
                    color: chnokWhiteText,
                    boxShadow: chnokBoxShadow,
                    borderRadius: chnokSmallBorderRadius,
                  ),
                  padding: const EdgeInsets.all(chnokDefaultPadding / 4),
                  child: Column(
                    children: [
                      Container(
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: chnokSmallBorderRadius,
                          color: chnokLightCardColor,
                          image: DecorationImage(
                            image: Image.asset(category.imageSrc).image,
                            fit: BoxFit.cover,
                          ),
                        ),
                        padding: const EdgeInsets.all(chnokDefaultPadding / 4),
                        alignment: Alignment.topRight,
                        child: isSelected
                            ? SvgPicture.asset(CHNODAssetIcons.selected)
                            : null,
                      ),
                      const SizedBox(height: chnokDefaultPadding / 2),
                      Expanded(
                        child: Center(
                          child: Text(
                            category.fullName,
                            style: const TextStyle(fontSize: 12, height: 1),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
