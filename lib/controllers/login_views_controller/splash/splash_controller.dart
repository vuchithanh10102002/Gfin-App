import 'package:get/get.dart';
import 'package:gfin/configs/configs.dart';

import '../../../app/routes.dart';
import '../../../database/table/token_table.dart';
import '../../../models/table/token.dart';
import '../../../services/repository/app_id_repository.dart';
import '../../../services/response/api_response.dart';
import '../../app_controllers/app_data_controller.dart';
import '../../app_controllers/user_controller.dart';

class SplashController extends GetxController {
  final AppIdRepository _appIdRepository = AppIdRepository();

  final Rx<ApiResponse<String>> appIdResponse =
      ApiResponse<String>.loading().obs;

  var hasNavigated = false;

  final UserController userController = Get.find<UserController>();
  final AppDataController appDataController = Get.find<AppDataController>();

  void setDataAppId(ApiResponse<String> res) {
    appIdResponse.value = res;
  }

  Future<void> fetchDataAppId() async {
    try {
      setDataAppId(ApiResponse.loading());
      // final String data = await _appIdRepository.getData(null);

      await TokensTable.insert(Token(app_id: Configs.appId));
      setDataAppId(ApiResponse.completed(Configs.appId));
    } catch (e, s) {
      s.printError();
      setDataAppId(ApiResponse.error(e.toString()));
    }
  }

  Future<void> initData() async {
    await TokensTable.getToken().then((value) async {
      if (value == null) {
        await fetchDataAppId();
        // userController.setUserRes(ApiResponse.completed(null));
        // appDataController.setAppDataRes(ApiResponse.completed(null));
      } else {
        setDataAppId(ApiResponse.completed(value.app_id));
        // if (value.loginToken != null) {
        //   setTokenLogin(ApiResponse.completed(value.loginToken));
        // }
        if (value.is_login != null) {
          userController.setLogin(true);
        }
      }

      await userController.handleGetUser();
      await appDataController.handleGetAppData();
    });
  }

  Future<void> goToScreen() async {
    if (hasNavigated) return;
    hasNavigated = true;

    await Future.delayed(const Duration(seconds: 1), () {
      Get.offAllNamed(Routes.home);
    });
  }

  Future<void> goToLogin() async {
    if (hasNavigated) return;
    hasNavigated = true;
    // Get.offAllNamed(Routes.home);
    await Future.delayed(const Duration(seconds: 1), () {
      Get.offAllNamed(Routes.login);
    });
  }

  @override
  void onInit() {
    initData();
    super.onInit();
  }
}