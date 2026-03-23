import 'dart:async';
import 'package:hive/hive.dart';

import '../../models/attempt.dart';

class AttemptModelController extends CHNODBBoxController<AttemptModel> {
  @override
  TypeAdapter<AttemptModel> get adapter => AttemptModelAdapter();
}

abstract class CHNODBBoxController<Model> {
  String modelName = Model.toString();

  late TypeAdapter<Model> adapter;

  late Box<Model> box;

  Future<void> initBox() async {
    if (!Hive.isAdapterRegistered(adapter.typeId)) {
      Hive.registerAdapter<Model>(adapter);
    }
    box = await Hive.openBox(modelName);
  }

  Stream<BoxEvent> boxStream() => box.watch();

  Future<void> addModel(Model model) async {
    await box.add(model);
  }

  Future<void> putModel({required int indexModel, required Model model}) async {
    await box.put(box.keyAt(indexModel), model);
  }

  Future<void> updateList(List<Model> models) async {
    await box.clear();
    await box.addAll(models);
  }

  Future<void> deleteModel(int index) async {
    await box.delete(box.keyAt(index));
  }

  Future<void> deleteAll() async {
    await box.deleteAll(box.keys);
  }

  List<Model> getModels() => box.values.toList();

  Model? getLastModel() {
    List<Model> models = box.values.toList();
    if (models.isNotEmpty) {
      return models.last;
    }
    return null;
  }
}
