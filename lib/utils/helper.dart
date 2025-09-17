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

  static String shortCurrencyFormat(int amount) {
    if (amount >= 1000000000) {
      return '${(amount / 1000000000).toStringAsFixed(amount % 1000000000 == 0 ? 0 : 1)} tỷ';
    } else if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(amount % 1000000 == 0 ? 0 : 1)}tr';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(amount % 1000 == 0 ? 0 : 1)}k';
    } else {
      return amount.toString();
    }
  }
}