import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:gfin/views/widgets/show_dialog_success.dart';

import '../../configs/configs.dart';
import '../../models/login/request_data.dart';
import '../../models/upload/upload_file_model.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';


class NapGController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final Rx<ApiResponse<dynamic>> napGRes =
      ApiResponse<dynamic>.completed(null).obs;

  //image
  final Rx<String> image = ''.obs;
  final RxBool isUploadingAvatar = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final RxString uploadStatus = ''.obs;
  final Rx<ApiResponse<bool>> uploadImageRes = ApiResponse<bool>.completed(true).obs;

  void setUploadImageRes(ApiResponse<bool> res) {
    uploadImageRes.value = res;
  }

  void setNapGRes(ApiResponse<dynamic> res) {
    napGRes.value = res;
  }

  Future<void> uploadData(UploadFileModel req) async {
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
      image.value = '${Configs.baseUrl}/$res';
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
        icon: const Icon(Icons.check_circle, color: Colors.white),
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

  Future<void> handleUploadImage(File image) async {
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

    await uploadData(uploadFileModel);
  }

  Future<void> fetchNapG(RequestData req) async {
    setNapGRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());

      showDialogSuccess(
        text:
        'Đã gửi yêu cầu nạp G, vui lòng chờ quản trị viên xác nhận.\nMã đơn hàng: ${data['order_code']}',
      );

      Future.delayed(Duration.zero, () {
        Get.back();
      });


      setNapGRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setNapGRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> handleNapG(int id) async {
    RequestData requestData = RequestData(
        query: 'package_recharge',
        data: jsonEncode({
          'package_id': id,
          'content': '',
          'images': image.value,
          'payment_type': 0
        })
    );

    await fetchNapG(requestData);
  }
}