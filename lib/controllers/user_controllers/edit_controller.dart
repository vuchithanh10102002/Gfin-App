import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gfin/controllers/home_controllers/home_controller.dart';
import 'package:gfin/controllers/login_views_controller/password/accuracyOtpController.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/routes.dart';
import '../../configs/configs.dart';
import '../../database/table/token_table.dart';
import '../../models/login/form_data.dart';
import '../../models/login/request_data.dart';
import '../../models/table/token.dart';
import '../../models/table/user.dart';
import '../../models/upload/upload_file_model.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';
import '../../utils/validate.dart';
import '../app_controllers/user_controller.dart';

class EditController extends GetxController {
  UserController userController = Get.find<UserController>();
  final HomeController homeController = Get.put(HomeController());
  Rx<User> userEdit = User(
    id: 0,
    email: '',
    phone: '',
    level: 0,
    type: '',
    fullname: '',
    id_card_confirmed: 0,
    g_points: 0,
    total_followers: 0,
    total_followed: 0,
    avg_profit_loss: 0,
    avg_profit_loss_txt: ''
  ).obs;

  final Rx<FormDataError> formError = FormDataError().obs;
  final Rx<String> avatar = ''.obs;

  // Loading states for avatar upload
  final RxBool isUploadingAvatar = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final RxString uploadStatus = ''.obs;
  String tokenUpdateEmail = '';
  String email = '';

  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final AccuracyOtpController accuracyOtpController = Get.put(AccuracyOtpController(), permanent: true);

  final Rx<ApiResponse<bool>> uploadImageRes =
      ApiResponse<bool>.completed(true).obs;

  final Rx<ApiResponse<List<dynamic>>> updateUserRes =
      ApiResponse<List<dynamic>>.completed(null).obs;

  final Rx<ApiResponse<String>> updateEmailRes =
      ApiResponse<String>.completed(null).obs;

  final fullnameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final nicknameController = TextEditingController();
  final investmentExperienceController = TextEditingController();
  final educationLevelController = TextEditingController();
  final archievementController = TextEditingController();
  final introductionController = TextEditingController();

  void setUpdateUserRes(ApiResponse<List<dynamic>> res) {
    updateUserRes.value = res;
  }

  void setUpdateEmailRes(ApiResponse<String> res) {
    updateEmailRes.value = res;
  }

  @override
  void onInit() {
    initData();
    super.onInit();
  }

  void initData() {
    if(userController.userRes.value.data != null) {
      userEdit.value = userController.userRes.value.data!;

      avatar.value = userEdit.value.avatar ?? '';
      fullnameController.text = userEdit.value.fullname;
      emailController.text = userEdit.value.email;
      nicknameController.text = userEdit.value.nickname ?? '';
      phoneController.text = userEdit.value.phone;
      investmentExperienceController.text = userEdit.value.investment_experience ?? '';
      educationLevelController.text = userEdit.value.education_level ?? '';
      archievementController.text = userEdit.value.archievement ?? '';
      introductionController.text = userEdit.value.introduction ?? '';
    }

  }

  void setUploadImageRes(ApiResponse<bool> res) {
    uploadImageRes.value = res;
  }

  // Updated uploadData method with loading states
  Future<void> uploadData(UploadFileModel req, int type) async {
    // Set loading state
    isUploadingAvatar.value = true;
    uploadProgress.value = 0.0;
    uploadStatus.value = 'Đang tải ảnh lên...';

    setUploadImageRes(ApiResponse.loading());

    try {
      // Simulate upload progress (optional)
      uploadProgress.value = 0.3;

      final String res = await accessServerRepository.uploadFile(req);

      uploadProgress.value = 0.8;
      avatar.value = '${Configs.baseUrl}/$res';
      uploadProgress.value = 1.0;

      setUploadImageRes(ApiResponse.completed(true));
      uploadStatus.value = 'Tải ảnh thành công!';

      // Show success message
      Get.snackbar(
        'Thành công',
        'Tải ảnh lên thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: Icon(Icons.check_circle, color: Colors.white),
      );

      // Clear status after delay
      Future.delayed(Duration(seconds: 2), () {
        uploadStatus.value = '';
      });

    } catch (e, s) {
      s.printError();
      setUploadImageRes(ApiResponse.error(e.toString()));
      uploadStatus.value = 'Lỗi tải ảnh';

      // Show error message
      Get.snackbar(
        'Lỗi',
        'Không thể tải ảnh lên. Vui lòng thử lại.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
        icon: Icon(Icons.error, color: Colors.white),
      );

      // Clear error status after delay
      Future.delayed(Duration(seconds: 3), () {
        uploadStatus.value = '';
      });
    } finally {
      // Reset loading state
      isUploadingAvatar.value = false;
      uploadProgress.value = 0.0;
    }
  }

  Future<void> handleUploadImage(File image, int type) async {
    if (image == null) return;

    // // Validate file size (optional)
    // int fileSizeInBytes = image.lengthSync();
    // double fileSizeInMB = fileSizeInBytes / (1024 * 1024);
    //
    // if (fileSizeInMB > 5.0) { // 5MB limit
    //   Get.snackbar(
    //     'Lỗi',
    //     'Kích thước ảnh không được vượt quá 5 MB',
    //     snackPosition: SnackPosition.TOP,
    //     backgroundColor: Colors.orange,
    //     colorText: Colors.white,
    //     duration: Duration(seconds: 3),
    //     icon: Icon(Icons.warning, color: Colors.white),
    //   );
    //   return;
    // }

    Map<String, dynamic> data = {
    };

    RequestData requestData = RequestData(
      query: 'upload_image',
      data: json.encode(data),
    );

    UploadFileModel uploadFileModel = UploadFileModel(
      requestData: requestData.toMap(),
      file: image,
    );

    await uploadData(uploadFileModel, type);
  }

  Future<void> _handleUpdateUser(Map<String, dynamic> userData) async {
    RequestData resquestData = RequestData(
      query: 'user_update',
      data: jsonEncode(userData),
    );

    await _fetchUpdateUser(resquestData);
  }

  Future<void> _fetchUpdateUser(RequestData req) async {
    setUpdateUserRes(ApiResponse.loading());
    try {
      final List<dynamic> data = await accessServerRepository.postData(req.toMap());

      await userController.handleGetUser();

      Get.snackbar(
        'Thành công',
        'Cập nhật tài khoản thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: Icon(Icons.check_circle, color: Colors.white),
      );
      setUpdateUserRes(ApiResponse.completed(data));

      await Future.delayed(Duration(seconds: 1));
      Get.back();

    } catch (e, s) {
      s.printError();
      setUpdateUserRes(ApiResponse.completed(null));
    }
  }

  void validate(String fullname, String phone, String nickname, String investment_experience, String education_level, String archievement, String introduction) {
    if(fullname.isEmpty) {
      formError.value.name = 'Họ và tên không được để trống';
    }

    if (phone.isEmpty) {
      formError.value.phone = 'Họ và tên không được để trống';
    } else if (Validate.validateVNPhone(phone)) {
      formError.value.phone = '';
    } else {
      formError.value.phone = 'Vui lòng nhập đúng định dạng số điện thoại.';
    }

    if (formError.value == FormDataError()) {
      _handleUpdateUser({
        'avatar': avatar.value,
        'fullname': fullname,
        'phone': phone,
        'nickname': nickname,
        'investment_experience': investment_experience,
        'education_level': education_level,
        'archievement': archievement,
        'introduction': introduction
      });
    }
  }

  void validateEmail(String email) {
    if (email.isEmpty) {
      formError.value.email = 'Email không được để trống';
    } else if (email.isEmail) {
      formError.value.email = '';
    } else if (Validate.validateEmail(email)) {
      formError.value.email = '';
    } else {
      formError.value.email = 'Vui lòng nhập đúng định dạng email.';
    }

    formError.refresh();

    if (formError.value == FormDataError()) {
      handleUpdateEmail(email);
    }
  }

  Future<void> _fetchUpdateEmail(RequestData req) async {
    setUpdateEmailRes(ApiResponse.loading());
    try {
      final String data = await accessServerRepository.postData(req.toMap());
      accuracyOtpController.checkUpdateEmail.value = true;
      accuracyOtpController.checkCashOut.value = false;
      accuracyOtpController.checkResetPass.value = false;
      accuracyOtpController.checkRegister.value = false;

      accuracyOtpController.tokenUpdateEmail = data;

      setUpdateEmailRes(ApiResponse.completed(data));

      await accuracyOtpController.getOtpUpdateEmail(email);
      Get.toNamed(Routes.accuracyOTP);

    } catch (e, s) {
      s.printError();
      setUpdateEmailRes(ApiResponse.completed(null));
    }
  }


  Future<void> handleUpdateEmail(String emailStr) async {
    email = emailStr;
    RequestData resquestData = RequestData(
      query: 'user_update_email',
      data: jsonEncode({
        'email': email
      }),
    );

    await _fetchUpdateEmail(resquestData);
  }

  Future<void> handleDeleteAccount() async {
    RequestData requestData = RequestData(query: 'user_delete_account', data: '');
    
    try {
      final data = await accessServerRepository.postData(requestData.toMap());

      await TokensTable.delete();
      homeController.handleLogout();

      Get.snackbar(
        'Thành công',
        'Xóa tài khoản thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: Icon(Icons.check_circle, color: Colors.white),
      );

      await Future.delayed(const Duration(milliseconds: 1));

      Get.offAllNamed(Routes.login);

    } catch(e, s) {
      s.printError();
    }
  }

  // Helper methods
  void clearUploadStatus() {
    uploadStatus.value = '';
    uploadProgress.value = 0.0;
  }

  bool get canUploadAvatar => !isUploadingAvatar.value;

  @override
  void onClose() {
    fullnameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nicknameController.dispose();
    investmentExperienceController.dispose();
    educationLevelController.dispose();
    archievementController.dispose();
    introductionController.dispose();
    super.onClose();
  }
}