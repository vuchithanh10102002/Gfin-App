import '../controllers/app_controllers/user_controller.dart';
import 'package:get/get.dart';

class Helper {
  static String errorMessage(String error) {
    return error.startsWith("Exception:")
        ? error.replaceFirst("Exception: ", "")
        : error;
  }

  static bool checkLogin() {
    UserController userController = Get.find<UserController>();
    return userController.isLogin.value;
  }
}