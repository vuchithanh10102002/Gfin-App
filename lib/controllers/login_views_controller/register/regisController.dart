import 'package:get/get.dart';
import 'package:gfin/controllers/login_views_controller/password/accuracyOtpController.dart';

import '../../../app/routes.dart';
import '../../../database/table/token_table.dart';
import '../../../models/login/form_data.dart';
import '../../../models/login/request_data.dart';
import '../../../models/login/resgister_data.dart';
import '../../../models/table/token.dart';
import '../../../models/table/user.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../utils/helper.dart';
import '../../../utils/validate.dart';
import '../../app_controllers/app_data_controller.dart';
import '../../app_controllers/user_controller.dart';


class Regiscontroller extends GetxController {
  final UserController _userController = Get.find<UserController>();
  final AppDataController _appDataController = Get.find<AppDataController>();
  final AccuracyOtpController _accuracyOtpController = Get.put(AccuracyOtpController(), permanent: true);

  final AccessServerRepository _accessServerRepository = AccessServerRepository();

  final Rx<FormDataError> formError = FormDataError().obs;

  final Rx<ApiResponse<Map<String, dynamic>>> registerRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final RxBool showPassword = false.obs;
  final RxBool showConfirmPassword = false.obs;
  

  void handleShowPassword() {
    showPassword.value = !showPassword.value;
  }

  void handleShowConfirmPassword() {
    showConfirmPassword.value = !showConfirmPassword.value;
  }

  void setTokenRegister(ApiResponse<Map<String, dynamic>> res) {
    registerRes.value = res;
  }

  Future<void> _fetchTokenRegister(RequestData req) async {
    setTokenRegister(ApiResponse.loading());
    try {
      final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());

      Token? value = await TokensTable.getToken();

      if (value == null || value.app_id.isEmpty) {
        throw Exception('Lỗi không có App id.');
      }

      // String user_id = data['user_id'];
      //
      // _userController.setUserRes(ApiResponse.completed(user_id));

      await _accuracyOtpController.getAccuracyOtp(data['user_id']);

      _accuracyOtpController.checkRegister.value = true;
      _accuracyOtpController.checkCashOut.value = false;
      _accuracyOtpController.checkResetPass.value = false;
      _accuracyOtpController.checkUpdateEmail.value = false;

      setTokenRegister(ApiResponse.completed(data));


      Get.toNamed(Routes.accuracyOTP);
    } catch (e, s) {
      s.printError();
      formError.value.email = Helper.errorMessage(e.toString());
      formError.refresh();
      setTokenRegister(ApiResponse.completed(null));
    }
  }

  Future<void> _handleRegister(RegisterData registerData) async {
    RequestData resquestData = RequestData(
      query: 'register',
      data: registerData.toJson(),
    );

    await _fetchTokenRegister(resquestData);
  }

  void validate(
      String name,
      String email,
      String phone,
      String password,
      String confirmPassword,
      String invite_code,
  ) {
    if (name.isEmpty) {
      formError.value.name = 'Vui lòng nhập họ và tên.';
    }

    if (email.isEmpty) {
      formError.value.email = 'Email không được để trống';
    } else if (email.isEmail) {
      formError.value.email = '';
    } else if (Validate.validateEmail(email)) {
      formError.value.email = '';
    } else {
      formError.value.email = 'Vui lòng nhập đúng định dạng email.';
    }

    if (phone.isEmpty) {
      formError.value.phone = 'Vui lòng nhập số điện thoại.';
    } else if (Validate.validateVNPhone(phone)) {
      formError.value.phone = '';
    } else {
      formError.value.phone = 'Vui lòng nhập đúng định dạng số điện thoại.';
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
      RegisterData registerData = RegisterData(
        fullname: name,
        email: email,
        password: password,
        invite_code: invite_code,
        phone: phone,
      );

      _accuracyOtpController.email.value = email;

      _handleRegister(registerData);
    }
  }
}