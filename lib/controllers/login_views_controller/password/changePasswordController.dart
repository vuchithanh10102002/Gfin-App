import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/login_views_controller/password/accuracyOtpController.dart';

import '../../../app/routes.dart';
import '../../../models/login/form_data.dart';
import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../utils/validate.dart';

class ChangePasswordController extends GetxController {

  final Rx<FormDataError> formError = FormDataError().obs;

  final RxBool showPassword = false.obs;
  final RxBool showConfirmPassword = false.obs;

  final AccessServerRepository _accessServerRepository = AccessServerRepository();
  final AccuracyOtpController _accuracyOtpController = Get.find<AccuracyOtpController>();

  final Rx<ApiResponse<bool>> changePasswordRes =
      ApiResponse<bool>.completed(null).obs;

  void handleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  void handleShowConfirmPassword() {
    showConfirmPassword.value = !showConfirmPassword.value;
  }

  void setChangePassRes(ApiResponse<bool> res) {
    changePasswordRes.value = res;
  }

  Future<void> _fetchChangePassword(RequestData req) async {
    try {
      await _accessServerRepository.postData(req.toMap());

      setChangePassRes(ApiResponse.completed(true));
      Get.snackbar(
        'Thông báo',
        'Cập nhập thành công.',
        icon: const Icon(Icons.check, color: Colors.green),
        colorText: Colors.white,
        backgroundColor: const Color(0xFF312E2E),
      );

      Get.offAllNamed(Routes.login);
    } catch (e, s) {
      s.printError();
      setChangePassRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _handleChangePassword(String password) async {

    RequestData resquestData = RequestData(
      query: 'user_forgot_change_pass',
      data: json.encode({
        'password': password,
        'token': _accuracyOtpController.tokenChangePass.value
      }),
    );

    await _fetchChangePassword(resquestData);
  }

  void validate(String password, String confirmPassword) {
    if (password.isEmpty) {
      formError.value.password = 'Mật khẩu không được để trống';
    } else if (password.length <= 6) {
      formError.value.password = 'Mật khẩu phải lớn hơn 6 ký tự';
    } else if (!Validate.validatePassword(password)) {
      formError.value.password = 'Mật khẩu phải gồm ít nhất 1 số, 1 chữ hoa, 1 chữ thường và 1 ký tự đặc biệt';
    } else {
      formError.value.password = '';
    }

    if (confirmPassword.isEmpty) {
      formError.value.confirmPassword = 'Mật khẩu nhập lại không được để trống';
    } else if (password != confirmPassword) {
      formError.value.confirmPassword =
      'Mật khẩu nhập lại không khớp, vui lòng nhập lại!';
    } else {
      formError.value.confirmPassword = '';
    }

    formError.refresh();

    if (formError.value == FormDataError()) {
      _handleChangePassword(password);
    }
  }
}