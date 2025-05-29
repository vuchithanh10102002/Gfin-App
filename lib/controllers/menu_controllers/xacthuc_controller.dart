import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';
import 'package:gfin/views/widgets/show_dialog_success.dart';

import '../../app/routes.dart';
import '../../configs/configs.dart';
import '../../database/table/token_table.dart';
import '../../models/login/request_data.dart';
import '../../models/table/token.dart';
import '../../models/upload/upload_file_model.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class XacthucController extends GetxController {
  final Rx<String> imageCccdTrc = ''.obs;
  final Rx<String> imageCccdSau = ''.obs;
  final RxBool confirmCccd = false.obs;
  String urlImage = '';

  // Loading states
  final RxBool isUploadingFront = false.obs;
  final RxBool isUploadingBack = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final RxString uploadStatus = ''.obs;


  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final UserController userController = Get.find<UserController>();

  final Rx<ApiResponse<bool>> uploadImageRes =
      ApiResponse<bool>.completed(true).obs;

  final Rx<ApiResponse<List<dynamic>>> xacthucRes =
      ApiResponse<List<dynamic>>.completed(null).obs;

  @override
  void onInit() {
    // TODO: implement onInit
    initData();
    super.onInit();
  }

  void initData() {
    imageCccdTrc.value = userController.userRes.value.data!.id_card_image_front ?? '';
    imageCccdSau.value = userController.userRes.value.data!.id_card_image_back ?? '';
    confirmCccd.value = userController.userRes.value.data!.id_card_confirmed == 1 ? true : false;
  }

  void setUploadImageRes(ApiResponse<bool> res) {
    uploadImageRes.value = res;
  }

  void setXacthucRes(ApiResponse<List<dynamic>> res) {
    xacthucRes.value = res;
  }

  // Updated uploadData method with loading states
  Future<void> uploadData(UploadFileModel req, int type) async {
    // Set loading state based on type
    if (type == 0) {
      isUploadingFront.value = true;
      uploadStatus.value = 'Đang tải mặt trước...';
    } else if (type == 1) {
      isUploadingBack.value = true;
      uploadStatus.value = 'Đang tải mặt sau...';
    }

    setUploadImageRes(ApiResponse.loading());
    uploadProgress.value = 0.0;

    try {
      // Simulate upload progress (optional)
      uploadProgress.value = 0.3;

      final String res = await accessServerRepository.uploadFile(req);

      uploadProgress.value = 0.8;

      urlImage = '${Configs.baseUrl}/$res';

      if (type == 0) {
        imageCccdTrc.value = urlImage;
        uploadStatus.value = 'Tải mặt trước thành công';
      }

      if (type == 1) {
        imageCccdSau.value = urlImage;
        uploadStatus.value = 'Tải mặt sau thành công';
      }

      uploadProgress.value = 1.0;
      setUploadImageRes(ApiResponse.completed(true));

      // Show success message
      Get.snackbar(
        'Thành công',
        type == 0 ? 'Tải mặt trước CCCD thành công' : 'Tải mặt sau CCCD thành công',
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

      // Set error status
      if (type == 0) {
        uploadStatus.value = 'Lỗi tải mặt trước';
      } else if (type == 1) {
        uploadStatus.value = 'Lỗi tải mặt sau';
      }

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
      // Reset loading states
      if (type == 0) {
        isUploadingFront.value = false;
      } else if (type == 1) {
        isUploadingBack.value = false;
      }
      uploadProgress.value = 0.0;
    }
  }

  Future<void> handleUploadImage(File image, int type) async {
    if (image == null) return;

    Map<String, dynamic> data = {
    };

    RequestData requestData = RequestData(
      query: 'upload_image',
      // token_login: value
      data: json.encode(data),
    );

    UploadFileModel uploadFileModel = UploadFileModel(
      requestData: requestData.toMap(),
      file: image,
    );

    await uploadData(uploadFileModel, type);
  }

  // Retry upload functionality
  Future<void> retryUpload(File image, int type) async {
    await handleUploadImage(image, type);
  }

  // Clear all images
  void clearAllImages() {
    imageCccdTrc.value = '';
    imageCccdSau.value = '';
    isUploadingFront.value = false;
    isUploadingBack.value = false;
    uploadProgress.value = 0.0;
    uploadStatus.value = '';
    setUploadImageRes(ApiResponse.completed(true));
  }

  // Clear specific image
  void clearImage(int type) {
    if (type == 0) {
      imageCccdTrc.value = '';
      isUploadingFront.value = false;
    } else if (type == 1) {
      imageCccdSau.value = '';
      isUploadingBack.value = false;
    }
  }

  // Check if both images are uploaded
  bool get isBothImagesUploaded {
    return imageCccdTrc.value.isNotEmpty && imageCccdSau.value.isNotEmpty;
  }

  // Check if any upload is in progress
  bool get isAnyUploadInProgress {
    return isUploadingFront.value || isUploadingBack.value;
  }

  // Get loading state for specific type
  bool isUploading(int type) {
    return type == 0 ? isUploadingFront.value : isUploadingBack.value;
  }

  // Get image URL for specific type
  String getImageUrl(int type) {
    return type == 0 ? imageCccdTrc.value : imageCccdSau.value;
  }

  // Get upload status message
  String getUploadStatusMessage(int type) {
    if (type == 0 && isUploadingFront.value) {
      return 'Đang tải mặt trước...';
    } else if (type == 1 && isUploadingBack.value) {
      return 'Đang tải mặt sau...';
    }
    return '';
  }

  Future<void> handleSendXacthuc() async {
    if(imageCccdTrc.value.isEmpty) {
      showDialogError(error: 'Vui lòng tải ảnh mặt trước cccd!');
      return;
    }

    if(imageCccdSau.value.isEmpty) {
      showDialogError(error: 'Vui lòng tải ảnh mặt sau cccd!');
      return;
    }

    RequestData resquestData = RequestData(
      query: 'user_request_confirm_id',
      data: json.encode({
        'id_card_image_front': imageCccdTrc.value,
        'id_card_image_back': imageCccdSau.value
      }),
    );

    await _fetchSendXacthuc(resquestData);
  }

  Future<void> _fetchSendXacthuc(RequestData req) async {
    setXacthucRes(ApiResponse.loading());

    try {
      final List<dynamic> data = await accessServerRepository.postData(req.toMap());
      Token? value = await TokensTable.getToken();

      if (value == null || value.app_id.isEmpty) {
        throw Exception('Lỗi không có App id.');
      }
      userController.handleGetUser();
      Get.offAllNamed(Routes.xacthucNotifyView);


      setXacthucRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setXacthucRes(ApiResponse.completed(null));
    }
  }


}