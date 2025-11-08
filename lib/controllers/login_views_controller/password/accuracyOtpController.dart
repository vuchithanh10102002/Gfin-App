import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/login_views_controller/login/loginController.dart';
import 'package:gfin/utils/validate.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final LoginController _loginController = Get.find<LoginController>();

  RxInt remainingTime = (60).obs; // Thời gian còn lại (giây)
  RxInt minutes = 0.obs; // Phút
  RxInt seconds = 0.obs; // Giây

  RxString email = 'webi.@gmail.com'.obs;
  RxInt userId = 0.obs;
  RxBool showIndicator = false.obs;
  RxBool checkRegister = false.obs;
  RxBool checkResetPass = false.obs;
  RxBool checkUpdateEmail = false.obs;
  RxBool checkCashOut = false.obs;

  String tokenOtp = '';
  RxString tokenChangePass = ''.obs;
  String tokenUpdateEmail = '';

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

      if(checkUpdateEmail.value) {
        final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());

        User user = User.fromMap(data);
        _userController.setUserRes(ApiResponse.completed(user));
        _loginController.updateCredentials(email.value, '');

        Get.snackbar(
          'Thành công',
          'Cập nhật email thành công!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
          icon: Icon(Icons.check_circle, color: Colors.white),
        );

        await Future.delayed(Duration(seconds: 1));

        Get.offAllNamed(Routes.home);
        Get.toNamed(Routes.userInfo);
        Get.toNamed(Routes.editUser);
      }

      if(checkCashOut.value) {
        final data = await _accessServerRepository.postData(req.toMap());

        print(data);
        Get.toNamed(Routes.ruttienView);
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

  Future<void> _handleAccuracyOtpUpdateEmail(String pin) async {
    RequestData resquestData = RequestData(
      query: 'user_confirm_update_email',
      data: json.encode({
        'token': tokenUpdateEmail,
        'otp': pin
      }),
    );

    await _fetchAccuracyOtp(resquestData);
  }

  Future<void> handleAccuracyOtpCashOut() async {
    await getOtpCashOut();
    checkCashOut.value = true;
    checkRegister.value = false;
    checkResetPass.value = false;
    checkUpdateEmail.value = false;

    Get.toNamed(Routes.accuracyOTP);
  }

  void setAccuracyOtp(String pin) {
    _handleAccuracyOtp(pin);
  }

  void setAccuracyOtpChangePass(String pin) {
    _handleAccuracyOtpChangePass(pin);
  }

  void setAccuracyOtpUpdateEmail(String pin) {
    _handleAccuracyOtpUpdateEmail(pin);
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

  Future<void> getOtpUpdateEmail(String emailStr) async {
    email.value = emailStr;
    RequestData resquestData = RequestData(
      query: 'send_otp_update_email',
      data: json.encode({
        'email': email.value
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

  Future<void> getOtpCashOut() async {
    RequestData requestData = RequestData(
        query: 'cash_out_send_otp',
        data: ''
    );

    try {
      final data = await _accessServerRepository.postData(requestData.toMap());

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
