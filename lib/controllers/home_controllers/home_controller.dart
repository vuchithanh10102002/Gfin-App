import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../database/table/token_table.dart';
import '../../models/table/token.dart';
import '../app_controllers/user_controller.dart';


class HomeController extends GetxController {
  Future<void> handleLogout() async {
    await TokensTable.getToken().then((value) async {
      if (value == null) return;
      Token token = Token(
        app_id: value.app_id,
        login_token: value.login_token,
        user_id: value.user_id,
        is_login: null,
      );
      await TokensTable.update(token: token);

      UserController userController = Get.find<UserController>();
      userController.setLogin(false);
      // userController.userRes.value.data?.is_login = null;
      Get.offAllNamed(Routes.login);
    });
  }
}