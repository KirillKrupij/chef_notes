import 'package:chef_note_1516/models/attempt.dart';
import 'package:hive/hive.dart';
import 'db_box_controller.dart';

class CHNODBController {
  late AttemptModelController attemptModelController;

  Future<void> initDB() async {
    if (!Hive.isAdapterRegistered(AttemptCategoryAdapter().typeId)) {
      Hive.registerAdapter(AttemptCategoryAdapter());
    }
    attemptModelController = AttemptModelController();
    await attemptModelController.initBox();
  }
}
