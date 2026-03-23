import 'dart:typed_data';
import 'package:chef_note_1516/models/attempt.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('AttemptModel', () {
    test('should create instance with correct properties', () {
      final id = const Uuid().v1();
      final images = <Uint8List>[];
      final category = AttemptCategory.soups;
      final title = 'Test Recipe';
      final desc = 'Test Description';
      final createdAt = DateTime.now();

      final model = AttemptModel(
        id: id,
        images: images,
        category: category,
        title: title,
        desc: desc,
        createdAt: createdAt,
      );

      expect(model.id, id);
      expect(model.images, images);
      expect(model.category, category);
      expect(model.title, title);
      expect(model.desc, desc);
      expect(model.createdAt, createdAt);
    });

    test('copyWith should create new instance with updated fields', () {
      final original = AttemptModel(
        id: '1',
        images: [],
        category: AttemptCategory.soups,
        title: 'Original',
        desc: 'Original Desc',
        createdAt: DateTime(2023, 1, 1),
      );

      final updated = original.copyWith(
        images: [
          Uint8List.fromList([1, 2, 3]),
        ],
        category: AttemptCategory.desserts,
        title: 'Updated',
        desc: 'Updated Desc',
      );

      expect(updated.id, '1');
      expect(updated.images, hasLength(1));
      expect(updated.category, AttemptCategory.desserts);
      expect(updated.title, 'Updated');
      expect(updated.desc, 'Updated Desc');
      expect(updated.createdAt, DateTime(2023, 1, 1));
    });
  });

  group('AttemptCategory', () {
    test('fullName should return correct string for each category', () {
      expect(AttemptCategory.soups.fullName, 'Soups');
      expect(AttemptCategory.desserts.fullName, 'Desserts');
      expect(AttemptCategory.vegan.fullName, 'Vegan');
      expect(AttemptCategory.meatAndBbq.fullName, 'Meat & BBQ');
    });

    test('imageSrc should return correct path for each category', () {
      expect(AttemptCategory.soups.imageSrc, 'assets/images/category/0.png');
      expect(AttemptCategory.desserts.imageSrc, 'assets/images/category/8.png');
      expect(AttemptCategory.vegan.imageSrc, 'assets/images/category/15.png');
    });

    test('values should contain all categories', () {
      expect(AttemptCategory.values, hasLength(20));
    });
  });
}
