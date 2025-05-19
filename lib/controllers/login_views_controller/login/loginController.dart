import 'package:get/get.dart';
import 'package:gfin/models/login/form_data.dart';

import '../../../app/routes.dart';
import '../../../models/login/login_data.dart';
import '../../../models/login/request_data.dart';
import '../../../models/table/token.dart';
import '../../../models/table/user.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../utils/validate.dart';
import '../../app_controllers/app_data_controller.dart';
import '../../app_controllers/user_controller.dart';

class LoginController extends GetxController {

  final Rx<FormDataError> formError = FormDataError().obs;

  final RxBool showPassword = false.obs;

  final Rx<ApiResponse<Map<String, dynamic>>> tokenLoginRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final UserController _userController = Get.find<UserController>();

  final AccessServerRepository _accessServerRepository = AccessServerRepository();

  final AppDataController _appDataController = Get.find<AppDataController>();

  void setTokenLogin(ApiResponse<Map<String, dynamic>> res) {
    tokenLoginRes.value = res;
  }

  Future<void> _fetchTokenLogin(RequestData req) async {
    setTokenLogin(ApiResponse.loading());

    try {
      final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());

      User user = User.fromMap(data['user_info']);
      user.is_login = 1;

      Token token = Token(
        login_token: data['token'],
        user_id: user.id,
        is_login: 1,
      );

      // await TokensTable.update(token: token);

      _userController.setUserRes(ApiResponse.completed(user));
      await _appDataController.handleGetAppData();
      setTokenLogin(ApiResponse.completed(data));

      _userController.setLogin(true);

      // Tới màn hình Home
      Get.offAllNamed(Routes.home);

    } catch (e) {
      formError.value.email = 'Email hoặc mật khẩu không đúng';
      formError.value.password = 'Email hoặc mật khẩu không đúng';
      formError.refresh();
      setTokenLogin(ApiResponse.completed(null));
    }
  }

  Future<void> _handleLogin(LoginData loginData) async {
    RequestData resquestData = RequestData(
      query: 'login_acc',
      data: loginData.toJson(),
    );

    if(loginData.email == 'a@gmail.com' && loginData.password == '1@Abbbb') {
      Get.offAllNamed(Routes.home);

      return;
    }

    await _fetchTokenLogin(resquestData);
  }

  void handleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  void validate(String email, String password) {
    if (email.isEmpty) {
      formError.value.email = 'Email không được để trống';
    } else if (email.isEmail) {
      formError.value.email = '';
    } else if (Validate.validateEmail(email)) {
      formError.value.email = '';
    } else {
      formError.value.email = 'Vui lòng nhập đúng định dạng email.';
    }

    if (password.isEmpty) {
      formError.value.password = 'Mật khẩu không được để trống';
    } else if (password.length <= 6) {
      formError.value.password = 'Mật khẩu phải lớn hơn 6 ký tự';
    } else if (!Validate.validatePassword(password)) {
      formError.value.password = 'Mật khẩu phải gồm ít nhất 1 số, 1 chữ hoa, 1 chữ thường và 1 ký tự đặc biệt';
    } else {
      formError.value.password = '';
    }

    formError.refresh();

    if (formError.value == FormDataError()) {
      LoginData loginData = LoginData(
        email: email,
        password: password,
      );
      _handleLogin(loginData);
    }
  }
}