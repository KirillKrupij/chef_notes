import 'dart:typed_data';
import 'package:hive_flutter/hive_flutter.dart';

part 'attempt.g.dart';

@HiveType(typeId: 1)
class AttemptModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final List<Uint8List> images;
  @HiveField(2)
  final AttemptCategory category;
  @HiveField(3)
  final String title;
  @HiveField(4)
  final String desc;
  @HiveField(5)
  final DateTime createdAt;

  AttemptModel copyWith({
    required List<Uint8List> images,
    required AttemptCategory category,
    required String title,
    required String desc,
  }) {
    return AttemptModel(
      id: id,
      images: images,
      category: category,
      title: title,
      desc: desc,
      createdAt: createdAt,
    );
  }

  AttemptModel({
    required this.id,
    required this.images,
    required this.category,
    required this.title,
    required this.desc,
    required this.createdAt,
  });
}

@HiveType(typeId: 2)
enum AttemptCategory {
  @HiveField(0)
  soups,
  @HiveField(1)
  bakery,
  @HiveField(2)
  salads,
  @HiveField(3)
  pasta,
  @HiveField(4)
  mainDishes,
  @HiveField(5)
  snacksAndSandwiches,
  @HiveField(6)
  breakfast,
  @HiveField(7)
  fastFood,
  @HiveField(8)
  desserts,
  @HiveField(9)
  drinks,
  @HiveField(10)
  cocktails,
  @HiveField(11)
  worldCuisine,
  @HiveField(12)
  saucesAndSeasonings,
  @HiveField(13)
  preserves,
  @HiveField(14)
  experiments,
  @HiveField(15)
  vegan,
  @HiveField(16)
  meatAndBbq,
  @HiveField(17)
  seafood,
  @HiveField(18)
  seasonSpecials,
  @HiveField(19)
  riceAndGrains,
}

extension AttemptCategoryExtension on AttemptCategory {
  String get fullName => [
    'Soups',
    'Bakery',
    'Salads',
    'Pasta',
    'Main Dishes',
    'Snacks & Sandwiches',
    'Breakfast',
    'Fast Food',
    'Desserts',
    'Drinks',
    'Cocktails',
    'World Cuisine',
    'Sauces & Seasonings',
    'Preserves',
    'Experiments',
    'Vegan',
    'Meat & BBQ',
    'Seafood',
    'Season Specials',
    'Rice & Grains',
  ][index];

  String get imageSrc => 'assets/images/category/$index.png';
}
