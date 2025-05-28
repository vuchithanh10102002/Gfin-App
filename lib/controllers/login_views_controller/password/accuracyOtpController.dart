import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/utils/validate.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';

import '../../../app/routes.dart';
import '../../../database/table/token_table.dart';
import '../../../models/login/request_data.dart';
import '../../../models/table/token.dart';
import '../../../models/table/user.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../views/widgets/show_dialog_success.dart';
import '../../app_controllers/app_data_controller.dart';
import '../../app_controllers/user_controller.dart';

class AccuracyOtpController extends GetxController {

  final AccessServerRepository _accessServerRepository = AccessServerRepository();

  final UserController _userController = Get.find<UserController>();
  final AppDataController _appDataController = Get.find<AppDataController>();

  RxInt remainingTime = (60).obs; // Thời gian còn lại (giây)
  RxInt minutes = 0.obs; // Phút
  RxInt seconds = 0.obs; // Giây

  RxString email = 'webi.@gmail.com'.obs;
  RxInt userId = 0.obs;
  RxBool showIndicator = false.obs;
  RxBool checkRegister = false.obs;
  RxBool checkResetPass = false.obs;

  String tokenOtp = '';
  RxString tokenChangePass = ''.obs;

  final Rx<ApiResponse<Map<String, dynamic>>> registerRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  void setTokenRegister(ApiResponse<Map<String, dynamic>> res) {
    registerRes.value = res;
  }

  @override
  void onInit() {

    super.onInit();
  }

  void handleShowIndicator(bool value) {
    showIndicator.value = value;
  }

  Future<void> _fetchAccuracyOtp(RequestData req) async {
    try {
      if(checkRegister.value) {
        final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());

        Token? value = await TokensTable.getToken();

        if (value == null || value.app_id.isEmpty) {
          throw Exception('Lỗi không có App id.');
        }

        User user = User.fromMap(data['user_info']);
        user.is_login = 1;

        Token token = Token(
          app_id: value.app_id,
          login_token: data['token'],
          user_id: user.id,
          is_login: 1,
        );

        await TokensTable.update(token: token);
        _userController.setUserRes(ApiResponse.completed(user));
        await _appDataController.handleGetAppData();

        setTokenRegister(ApiResponse.completed(data));

        _userController.setLogin(true);

        showDialogSuccess(text: 'Tạo tài khoản thành công!');

        Get.offAllNamed(Routes.home);
      }

      if(checkResetPass.value) {
        final String data = await _accessServerRepository.postData(req.toMap());

        Token? value = await TokensTable.getToken();

        if (value == null || value.app_id.isEmpty) {
          throw Exception('Lỗi không có App id.');
        }

        tokenChangePass.value = data;

        Get.toNamed(Routes.changePassword);
      }

    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> _handleAccuracyOtp(String pin) async {
    RequestData resquestData = RequestData(
      query: 'confirm_account',
      data: json.encode({
        'user_id': userId.value,
        'otp': pin
      }),
    );

    await _fetchAccuracyOtp(resquestData);
  }

  Future<void> _handleAccuracyOtpChangePass(String pin) async {
    RequestData resquestData = RequestData(
      query: 'user_confirm_forgot_otp',
      data: json.encode({
        'token': tokenOtp,
        'otp': pin
      }),
    );

    await _fetchAccuracyOtp(resquestData);
  }

  void setAccuracyOtp(String pin) {
    _handleAccuracyOtp(pin);
  }

  void setAccuracyOtpChangePass(String pin) {
    _handleAccuracyOtpChangePass(pin);
  }

  Future<void> getAccuracyOtp(int user_id) async {
    userId.value = user_id;
    RequestData resquestData = RequestData(
      query: 'send_otp_register',
      data: json.encode({
        'user_id': user_id
      }),
    );

    try {
      final List<dynamic> data = await _accessServerRepository.postData(resquestData.toMap());
      showIndicator.value = false;
      remainingTime.value = 60;
      startTimer();
    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> getAccuracyOtpChangePass(String emailStr) async {
    email.value = emailStr;
    print(email.value);
    RequestData resquestData = RequestData(
      query: 'send_otp_forgot_pass',
      data: json.encode({
        'email': email.value
      }),
    );

    try {
      final String data = await _accessServerRepository.postData(resquestData.toMap());
      tokenOtp = data;
      showIndicator.value = false;
      remainingTime.value = 60;
      startTimer();
    } catch (e, s) {
      s.printError();
    }
  }


  void startTimer() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
        minutes.value = remainingTime.value ~/ 60; // Tính phút
        seconds.value = remainingTime.value % 60; // Tính giây
      } else {
        showIndicator.value = true;
        timer.cancel(); // Dừng timer khi thời gian còn lại đạt 0
      }
    });
  }

}
