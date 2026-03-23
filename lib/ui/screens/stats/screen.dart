import 'package:chef_note_1516/data/styles.dart';
import 'package:chef_note_1516/main.dart';
import 'package:chef_note_1516/models/attempt.dart';
import 'package:chef_note_1516/services/value_controller.dart';
import 'package:chef_note_1516/ui/widgets/buttons/click_area.dart';
import 'package:chef_note_1516/ui/widgets/extensions.dart';
import 'package:flutter/material.dart';

class _Category {
  final AttemptCategory category;
  final int count;

  _Category addValue() {
    return _Category(category: category, count: count + 1);
  }

  _Category({required this.category, required this.count});
}

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  late CHNODValueController<bool> isWeekController;

  @override
  void initState() {
    isWeekController = CHNODValueController(true);
    super.initState();
  }

  @override
  void dispose() {
    isWeekController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<AttemptModel> models = chefNdbController.attemptModelController
        .getModels();

    List<_Category> categoryModels = [];

    final now = DateTime.now();

    DateTime weekAgo = now.subtract(const Duration(days: 7));
    DateTime monthAgo = now.subtract(const Duration(days: 30));

    int weekCount = 0;
    int monthCount = 0;

    for (var i in models) {
      int indexCategory = categoryModels.indexWhere(
        (element) => element.category == i.category,
      );
      if (indexCategory == -1) {
        categoryModels.add(_Category(category: i.category, count: 1));
      } else {
        categoryModels[indexCategory] = categoryModels[indexCategory]
            .addValue();
      }

      DateTime dateTime = i.createdAt;
      if (!dateTime.isBefore(weekAgo)) {
        weekCount++;
      }
      if (!dateTime.isBefore(monthAgo)) {
        monthCount++;
      }
    }

    categoryModels.sort((a, b) => b.count.compareTo(a.count));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(
        chnokDefaultPadding,
      ).copyWith(bottom: chnokBottomBarHeight + chnokDefaultPadding),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: const BoxDecoration(
                boxShadow: chnokBoxShadow,
                borderRadius: chnokLargeBorderRadius,
                color: chnokWhiteText,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: chnokDefaultPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: chnokLargeDefaultPadding / 2,
                    ),
                    child: Text(
                      'Notes Overall',
                      style: TextStyle(
                        fontSize: 15,
                        height: 22 / 15,
                        color: Color.fromRGBO(60, 60, 67, 0.6),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(border: cnhokBorder),
                    padding: const EdgeInsets.symmetric(
                      vertical: chnokLargeDefaultPadding * 0.75,
                    ),
                    child: Text(
                      models.length.toString(),
                      style: const TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                        color: chnokAccentColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: chnokDefaultPadding / 2),
            if (models.isNotEmpty)
              Column(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      boxShadow: chnokBoxShadow,
                      borderRadius: chnokLargeBorderRadius,
                      color: chnokWhiteText,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: chnokDefaultPadding,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: chnokLargeDefaultPadding / 2,
                          ),
                          child: Text(
                            'Top Categories',
                            style: TextStyle(
                              fontSize: 15,
                              height: 22 / 15,
                              color: Color.fromRGBO(60, 60, 67, 0.6),
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(border: cnhokBorder),
                          padding: const EdgeInsets.symmetric(
                            vertical: chnokLargeDefaultPadding * 0.75,
                          ),
                          child: Column(
                            children: [
                              Wrap(
                                runSpacing: chnokDefaultPadding / 2,
                                children: List.generate(
                                  categoryModels.length > 3
                                      ? 3
                                      : categoryModels.length,
                                  (index) {
                                    double fontSize = (24 - (4 * index))
                                        .toDouble();

                                    return SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        categoryModels[index].category.fullName,
                                        style: TextStyle(
                                          fontSize: fontSize,
                                          fontWeight: FontWeight.bold,
                                          color: chnokAccentColor,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: chnokDefaultPadding / 2),
                  Container(
                    decoration: const BoxDecoration(
                      boxShadow: chnokBoxShadow,
                      borderRadius: chnokLargeBorderRadius,
                      color: chnokWhiteText,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: chnokDefaultPadding,
                    ),
                    child: CHNODValueBuilder(
                      controller: isWeekController,
                      builder: (context, value) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: chnokLargeDefaultPadding / 2,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Average Notes in a',
                                    style: TextStyle(
                                      fontSize: 15,
                                      height: 22 / 15,
                                      color: Color.fromRGBO(60, 60, 67, 0.6),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: chnokLargeDefaultPadding / 2,
                                  ),
                                  Container(
                                    decoration: const BoxDecoration(
                                      color: Color.fromRGBO(
                                        118,
                                        118,
                                        128,
                                        0.12,
                                      ),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(100),
                                      ),
                                    ),
                                    padding: const EdgeInsets.all(
                                      chnokDefaultPadding / 4,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: CHNOClickArea(
                                            onTap: () =>
                                                isWeekController.value = true,
                                            child: Container(
                                              padding: const EdgeInsets.all(
                                                chnokLargeDefaultPadding / 4,
                                              ),
                                              decoration: value
                                                  ? const BoxDecoration(
                                                      color: chnokWhiteText,
                                                      borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(
                                                              100,
                                                            ),
                                                          ),
                                                    )
                                                  : null,
                                              child: Center(
                                                child: Text(
                                                  'Week',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    height: 18 / 14,
                                                    fontWeight: value
                                                        ? FontWeight.w600
                                                        : FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: CHNOClickArea(
                                            onTap: () =>
                                                isWeekController.value = false,
                                            child: Container(
                                              padding: const EdgeInsets.all(
                                                chnokLargeDefaultPadding / 4,
                                              ),
                                              decoration: !value
                                                  ? const BoxDecoration(
                                                      color: chnokWhiteText,
                                                      borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(
                                                              100,
                                                            ),
                                                          ),
                                                    )
                                                  : null,
                                              child: Center(
                                                child: Text(
                                                  'Month',
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    height: 18 / 14,
                                                    fontWeight: !value
                                                        ? FontWeight.w600
                                                        : FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                border: cnhokBorder,
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: chnokLargeDefaultPadding * 0.75,
                              ),
                              child: Text(
                                (value ? weekCount / 7 : monthCount / 30)
                                    .doubleToString,
                                style: const TextStyle(
                                  fontSize: 64,
                                  fontWeight: FontWeight.bold,
                                  color: chnokAccentColor,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
