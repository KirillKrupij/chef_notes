// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attempt.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AttemptModelAdapter extends TypeAdapter<AttemptModel> {
  @override
  final int typeId = 1;

  @override
  AttemptModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AttemptModel(
      id: fields[0] as String,
      images: (fields[1] as List).cast<Uint8List>(),
      category: fields[2] as AttemptCategory,
      title: fields[3] as String,
      desc: fields[4] as String,
      createdAt: fields[5] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, AttemptModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.images)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.title)
      ..writeByte(4)
      ..write(obj.desc)
      ..writeByte(5)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AttemptModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AttemptCategoryAdapter extends TypeAdapter<AttemptCategory> {
  @override
  final int typeId = 2;

  @override
  AttemptCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AttemptCategory.soups;
      case 1:
        return AttemptCategory.bakery;
      case 2:
        return AttemptCategory.salads;
      case 3:
        return AttemptCategory.pasta;
      case 4:
        return AttemptCategory.mainDishes;
      case 5:
        return AttemptCategory.snacksAndSandwiches;
      case 6:
        return AttemptCategory.breakfast;
      case 7:
        return AttemptCategory.fastFood;
      case 8:
        return AttemptCategory.desserts;
      case 9:
        return AttemptCategory.drinks;
      case 10:
        return AttemptCategory.cocktails;
      case 11:
        return AttemptCategory.worldCuisine;
      case 12:
        return AttemptCategory.saucesAndSeasonings;
      case 13:
        return AttemptCategory.preserves;
      case 14:
        return AttemptCategory.experiments;
      case 15:
        return AttemptCategory.vegan;
      case 16:
        return AttemptCategory.meatAndBbq;
      case 17:
        return AttemptCategory.seafood;
      case 18:
        return AttemptCategory.seasonSpecials;
      case 19:
        return AttemptCategory.riceAndGrains;
      default:
        return AttemptCategory.soups;
    }
  }

  @override
  void write(BinaryWriter writer, AttemptCategory obj) {
    switch (obj) {
      case AttemptCategory.soups:
        writer.writeByte(0);
        break;
      case AttemptCategory.bakery:
        writer.writeByte(1);
        break;
      case AttemptCategory.salads:
        writer.writeByte(2);
        break;
      case AttemptCategory.pasta:
        writer.writeByte(3);
        break;
      case AttemptCategory.mainDishes:
        writer.writeByte(4);
        break;
      case AttemptCategory.snacksAndSandwiches:
        writer.writeByte(5);
        break;
      case AttemptCategory.breakfast:
        writer.writeByte(6);
        break;
      case AttemptCategory.fastFood:
        writer.writeByte(7);
        break;
      case AttemptCategory.desserts:
        writer.writeByte(8);
        break;
      case AttemptCategory.drinks:
        writer.writeByte(9);
        break;
      case AttemptCategory.cocktails:
        writer.writeByte(10);
        break;
      case AttemptCategory.worldCuisine:
        writer.writeByte(11);
        break;
      case AttemptCategory.saucesAndSeasonings:
        writer.writeByte(12);
        break;
      case AttemptCategory.preserves:
        writer.writeByte(13);
        break;
      case AttemptCategory.experiments:
        writer.writeByte(14);
        break;
      case AttemptCategory.vegan:
        writer.writeByte(15);
        break;
      case AttemptCategory.meatAndBbq:
        writer.writeByte(16);
        break;
      case AttemptCategory.seafood:
        writer.writeByte(17);
        break;
      case AttemptCategory.seasonSpecials:
        writer.writeByte(18);
        break;
      case AttemptCategory.riceAndGrains:
        writer.writeByte(19);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AttemptCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
