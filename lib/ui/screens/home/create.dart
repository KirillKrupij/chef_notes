import 'dart:typed_data';

import 'package:chef_note_1516/data/assets.dart';
import 'package:chef_note_1516/data/styles.dart';
import 'package:chef_note_1516/main.dart';
import 'package:chef_note_1516/models/attempt.dart';
import 'package:chef_note_1516/services/value_controller.dart';
import 'package:chef_note_1516/ui/widgets/buttons/click_area.dart';
import 'package:chef_note_1516/ui/widgets/category.dart';
import 'package:chef_note_1516/ui/widgets/extensions.dart';
import 'package:chef_note_1516/ui/widgets/image.dart';
import 'package:chef_note_1516/ui/widgets/input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:uuid/uuid.dart';

class CreateAttemptScreen extends StatefulWidget {
  final AttemptModel? model;

  const CreateAttemptScreen({super.key, required this.model});

  static void show({
    required BuildContext context,
    AttemptModel? model,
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
            child: CreateAttemptScreen(model: model),
          ),
        );
      },
    );
  }

  @override
  State<CreateAttemptScreen> createState() => _CreateAttemptScreenState();
}

class _CreateAttemptScreenState extends State<CreateAttemptScreen> {
  late CHNODValueController<List<Uint8List>> imagesController;
  late CHNODValueController<AttemptCategory?> categoryController;
  late TextEditingController titleController;
  late TextEditingController descController;
  late CHNODValueController<bool> canSave;

  @override
  void initState() {
    AttemptModel? model = widget.model;
    List<Uint8List> images = [];

    if (model != null) {
      images.addAll([...model.images]);
    }
    imagesController = CHNODValueController(images)
      ..streamValue.listen((event) => _listener());
    categoryController = CHNODValueController(model?.category)
      ..streamValue.listen((event) => _listener());
    titleController = TextEditingController(text: model?.title)
      ..addListener(() => _listener());
    descController = TextEditingController(text: model?.desc)
      ..addListener(() => _listener());
    canSave = CHNODValueController(model != null);
    super.initState();
  }

  @override
  void dispose() {
    imagesController.dispose();
    categoryController.dispose();
    titleController.dispose();
    descController.dispose();
    canSave.dispose();
    super.dispose();
  }

  void _listener() {
    List<Uint8List> images = imagesController.value;
    AttemptCategory? category = categoryController.value;
    String title = titleController.text;
    String desc = descController.text;

    canSave.value =
        images.isNotEmpty &&
        category != null &&
        title.isNotEmpty &&
        desc.isNotEmpty;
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
        title: Text(widget.model != null ? 'Edit Attempt' : 'New Attempt'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: chnokDefaultPadding),
            child: CHNODValueBuilder(
              controller: canSave,
              builder: (context, value) {
                return CHNOClickArea(
                  onTap: () {
                    if (value) {
                      List<Uint8List> images = imagesController.value;
                      AttemptCategory category = categoryController.value!;
                      String title = titleController.text;
                      String desc = descController.text;

                      AttemptModel? model = widget.model;
                      if (model != null) {
                        int indexModel = chefNdbController
                            .attemptModelController
                            .getModels()
                            .indexWhere((element) => element.id == model.id);
                        chefNdbController.attemptModelController.putModel(
                          indexModel: indexModel,
                          model: model.copyWith(
                            images: images,
                            category: category,
                            title: title,
                            desc: desc,
                          ),
                        );
                      } else {
                        chefNdbController.attemptModelController.addModel(
                          AttemptModel(
                            id: const Uuid().v1(),
                            images: images,
                            category: category,
                            title: title,
                            desc: desc,
                            createdAt: DateTime.now().onlyDate,

                            // createdAt: DateTime.now().add(Duration(days: 1)).onlyDate,
                          ),
                        );
                      }
                      Navigator.pop(context);
                    }
                  },
                  child: SvgPicture.asset(CHNODAssetIcons.check(value)),
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(chnokDefaultPadding),
        child: SafeArea(
          child: Column(
            children: [
              CHNODImageInput(controller: imagesController),
              const SizedBox(height: chnokDefaultPadding),
              CHNODCategoryInput(controller: categoryController),
              const SizedBox(height: chnokDefaultPadding),
              Container(
                decoration: const BoxDecoration(
                  color: chnokLightCardColor,
                  borderRadius: chnokLargeBorderRadius,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: chnokDefaultPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CHNODTextInput(
                      hintText: 'Title',
                      controller: titleController,
                    ),
                    CHNODTextInput(
                      hintText: 'Description',
                      controller: descController,
                      type: CHNODTextInputType.multiline,
                      showBorder: true,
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
