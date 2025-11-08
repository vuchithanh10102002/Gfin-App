import 'package:get/get.dart';
import 'package:gfin/models/login/form_data.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/routes.dart';
import '../../../database/table/token_table.dart';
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

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var rememberMe = false.obs;
  var email = '';
  var password = '';

  @override
  void onInit() {
    super.onInit();
    loadSavedCredentials();
  }

  Future<void> loadSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    rememberMe.value = prefs.getBool('remember_me') ?? false;

    if (rememberMe.value) {
      emailController.text = prefs.getString('email') ?? '';
      passwordController.text = prefs.getString('password') ?? '';
    }
  }

  Future<void> saveCredentials(email, password) async {
    final prefs = await SharedPreferences.getInstance();

    prefs.setString('passwordConfirm', password);

    if (rememberMe.value) {
      await prefs.setBool('remember_me', true);
      await prefs.setString('email', email);
      await prefs.setString('password', password);
    } else {
      await prefs.setBool('remember_me', false);
      await prefs.remove('email');
      await prefs.remove('password');
    }
  }

  Future<void> updateCredentials(email, password) async {
    final prefs = await SharedPreferences.getInstance();

    String? emailCheck = prefs.getString('email');
    String? passwordCheck = prefs.getString('password');

    if (emailCheck != null && emailCheck.isNotEmpty && email != '') {
      await prefs.setString('email', email);
    }

    if(passwordCheck != null && passwordCheck.isNotEmpty && password != '') {
      await prefs.setString('password', password);
    }

    prefs.setString('passwordConfirm', password);
  }

  void toggleRememberMe(bool? value) {
    rememberMe.value = value ?? false;
  }

  void disposeControllers() {
    emailController.dispose();
    passwordController.dispose();
  }

  void setTokenLogin(ApiResponse<Map<String, dynamic>> res) {
    tokenLoginRes.value = res;
  }

  Future<void> fetchTokenLogin(RequestData req) async {
    setTokenLogin(ApiResponse.loading());

    try {
      final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());

      User user = User.fromMap(data['user_info']);
      user.is_login = 1;


      Token? value = await TokensTable.getToken();

      if (value == null || value.app_id.isEmpty) {
        throw Exception('Lỗi không có App id.');
      }

      Token token = Token(
        app_id: value.app_id,
        login_token: data['token'],
        user_id: user.id,
        is_login: 1,
      );

      await TokensTable.update(token: token);

      _userController.setUserRes(ApiResponse.completed(user));
      await _appDataController.handleGetAppData();
      setTokenLogin(ApiResponse.completed(data));

      _userController.setLogin(true);


      if(email != '' && password != '') {
        await saveCredentials(email, password);
      }

      // Get.snackbar(
      //   'Thông báo',
      //   'Đăng nhập thành công.',
      //   icon: const Icon(Icons.check, color: Colors.green),
      //   colorText: Colors.white,
      //   backgroundColor: const Color(0xFF312E2E),
      // );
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
      query: 'login',
      data: loginData.toJson(),
    );

    // if(loginData.email == 'a@gmail.com' && loginData.password == '1@Abbbb') {
    //   Get.offAllNamed(Routes.home);
    //
    //   return;
    // }

    email = loginData.email;
    password = loginData.password;

    await fetchTokenLogin(resquestData);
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