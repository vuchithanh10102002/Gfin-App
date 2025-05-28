import 'package:get/get.dart';
import 'package:gfin/database/gfin_database.dart';

import '../../database/gfin_database.dart';

class AppController extends GetxController {
  Future<void> initData() async {
    await GfinDatabase.instance.database;
  }

  @override
  void onInit() {
    initData();
    super.onInit();
  }
}
