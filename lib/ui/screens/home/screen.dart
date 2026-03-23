import 'dart:typed_data';

import 'package:chef_note_1516/data/assets.dart';
import 'package:chef_note_1516/data/styles.dart';
import 'package:chef_note_1516/main.dart';
import 'package:chef_note_1516/models/attempt.dart';
import 'package:chef_note_1516/services/value_controller.dart';
import 'package:chef_note_1516/ui/screens/home/show.dart';
import 'package:chef_note_1516/ui/widgets/buttons/click_area.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:pull_down_button/pull_down_button.dart';

import 'create.dart';

class _FilterModel {
  final bool isNewest;
  final List<AttemptCategory> category;

  _FilterModel clear() {
    return _FilterModel(isNewest: true, category: []);
  }

  _FilterModel changeCategory(List<AttemptCategory> category) {
    return _FilterModel(isNewest: isNewest, category: category);
  }

  _FilterModel toggleNewest(bool isNewest) {
    return _FilterModel(isNewest: isNewest, category: category);
  }

  _FilterModel({required this.isNewest, required this.category});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late CHNODValueController<_FilterModel> filterController;

  @override
  void initState() {
    filterController = CHNODValueController(
      _FilterModel(isNewest: true, category: []),
    );
    super.initState();
  }

  @override
  void dispose() {
    filterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: chefNdbController.attemptModelController.boxStream(),
      builder: (context, snapshot) {
        List<AttemptModel> attemptModels = chefNdbController
            .attemptModelController
            .getModels();

        if (attemptModels.isEmpty) {
          return SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.all(
                    chnokDefaultPadding * 1.5,
                  ).copyWith(
                    bottom: chnokBottomBarHeight + chnokDefaultPadding * 1.5,
                  ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Add New\nAttempt',
                    style: TextStyle(
                      fontSize: 48,
                      color: chnokAccentColor,
                      height: 1,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: chnokDefaultPadding * 1.5),
                  CHNOClickArea(
                    onTap: () => CreateAttemptScreen.show(context: context),
                    child: SvgPicture.asset(CHNODAssetIcons.addButton),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PullDownButton(
                  routeTheme: const PullDownMenuRouteTheme(
                    backgroundColor: chnokLightBackgroundColor,
                    borderRadius: chnokLargeBorderRadius,
                    width: 220,
                  ),
                  itemBuilder: (context) {
                    _FilterModel model = filterController.value;

                    return [
                      PullDownMenuHeader(
                        title: 'Newest',
                        onTap: () =>
                            filterController.value = model.toggleNewest(true),
                        leadingBuilder: (context, constraints) {
                          return Opacity(
                            opacity: model.isNewest ? 1 : 0,
                            child: SvgPicture.asset(CHNODAssetIcons.checkmark),
                          );
                        },
                      ),
                      PullDownMenuHeader(
                        title: 'Oldest',
                        onTap: () =>
                            filterController.value = model.toggleNewest(false),
                        leadingBuilder: (context, constraints) {
                          return Opacity(
                            opacity: model.isNewest ? 0 : 1,
                            child: SvgPicture.asset(CHNODAssetIcons.checkmark),
                          );
                        },
                      ),
                      PullDownMenuHeader(
                        title: 'Category',
                        iconWidget: Container(
                          color: chnokWhiteText,
                          child: Center(
                            child: SvgPicture.asset(CHNODAssetIcons.submenu),
                          ),
                        ),
                        onTap: () => _Show.show(
                          context: context,
                          initValue: model.category,
                          onSave: (category) =>
                              filterController.value = model.changeCategory(
                                category,
                              ),
                        ),
                        leadingBuilder: (context, constraints) =>
                            SvgPicture.asset(CHNODAssetIcons.category),
                        subtitle: model.category.isEmpty
                            ? null
                            : '${model.category.length} Selected',
                      ),
                      if (model.category.isNotEmpty || !model.isNewest)
                        PullDownMenuHeader(
                          onTap: () => filterController.value = model.clear(),
                          title: 'Clear Filter',
                          leadingBuilder: (context, constraints) =>
                              SvgPicture.asset(CHNODAssetIcons.clear),
                        ),
                    ];
                  },
                  buttonBuilder: (context, showMenu) {
                    return CHNOClickArea(
                      onTap: showMenu,
                      child: SvgPicture.asset(CHNODAssetIcons.filter),
                    );
                  },
                ),
                CHNOClickArea(
                  onTap: () => CreateAttemptScreen.show(context: context),
                  child: SvgPicture.asset(CHNODAssetIcons.addButton),
                ),
              ],
            ),
          ),
          body: CHNODValueBuilder(
            controller: filterController,
            builder: (context, value) {
              List<AttemptModel> models = attemptModels.where((element) {
                return value.category.isEmpty ||
                    value.category.contains(element.category);
              }).toList();

              if (value.isNewest) {
                models = models.reversed.toList();
              }

              return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: chnokDefaultPadding / 2,
                  crossAxisSpacing: chnokDefaultPadding / 2,
                  childAspectRatio: 17.5 / 24,
                ),
                padding: const EdgeInsets.all(chnokDefaultPadding / 2).copyWith(
                  bottom:
                      MediaQuery.of(context).viewPadding.bottom +
                      chnokDefaultPadding / 2 +
                      chnokBottomBarHeight,
                ),
                itemCount: models.length,
                itemBuilder: (context, index) => _Item(model: models[index]),
              );
            },
          ),
        );
      },
    );
  }
}

class _Item extends StatefulWidget {
  final AttemptModel model;

  const _Item({required this.model});

  @override
  State<_Item> createState() => _ItemState();
}

class _ItemState extends State<_Item> {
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
    return CHNOClickArea(
      onTap: () => Navigator.push(
        context,
        CupertinoPageRoute(
          builder: (context) => ShowAttemptScreen(model: widget.model),
          fullscreenDialog: true,
        ),
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: chnokWhiteText,
          boxShadow: chnokBoxShadow,
          borderRadius: chnokLargeBorderRadius,
        ),
        padding: const EdgeInsets.all(chnokDefaultPadding * 0.75),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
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
                    bottom: chnokDefaultPadding / 2,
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
                                  width: 6,
                                  height: 6,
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
            const SizedBox(height: chnokDefaultPadding * 0.75),
            SizedBox(
              height: 32,
              child: Text(
                widget.model.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 16 / 15,
                ),
              ),
            ),
            const SizedBox(height: chnokDefaultPadding / 2),
            Text(
              widget.model.category.fullName,
              style: const TextStyle(
                fontSize: 13,
                color: chnokAccentColor,
                height: 1,
              ),
            ),
            const SizedBox(height: chnokDefaultPadding / 4),
            Text(
              DateFormat('d MMMM yyyy').format(widget.model.createdAt),
              style: const TextStyle(
                fontSize: 10,
                color: chnokGreyColor,
                height: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Show extends StatefulWidget {
  final List<AttemptCategory> initValue;
  final Function(List<AttemptCategory> category) onSave;

  const _Show({required this.onSave, required this.initValue});

  static void show({
    required BuildContext context,
    required List<AttemptCategory> initValue,
    required Function(List<AttemptCategory> category) onSave,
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
            child: _Show(onSave: onSave, initValue: initValue),
          ),
        );
      },
    );
  }

  @override
  State<_Show> createState() => _ShowState();
}

class _ShowState extends State<_Show> {
  late CHNODValueController<List<AttemptCategory>> controller;

  @override
  void initState() {
    controller = CHNODValueController([...widget.initValue]);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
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
                if (value.isNotEmpty) {
                  return CHNOClickArea(
                    onTap: () {
                      widget.onSave(value);
                      Navigator.pop(context);
                    },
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

              bool isSelected = value.contains(category);

              return CHNOClickArea(
                onTap: () {
                  if (isSelected) {
                    controller.value = value..remove(category);
                  } else {
                    controller.value = value..add(category);
                  }
                },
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
