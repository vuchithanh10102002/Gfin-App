import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_list_controller.dart';

import '../../app/routes.dart';
import '../../configs/configs.dart';
import '../../models/login/request_data.dart';
import '../../models/upload/upload_file_model.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';


class CategoryEditController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final CategoryController categoryController = Get.find<CategoryController>();
  final CategoryListController categoryListController = Get.find<CategoryListController>();

  final Rx<ApiResponse<Map<String, dynamic>>> portFolioRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> userStockRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> stockAiRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;



  //valid stock
  final RxString nguongmuaError = ''.obs;
  final RxString nguongbanError = ''.obs;
  final RxString catloError = ''.obs;
  final RxString navError = ''.obs;

  //image
  final Rx<String> image = ''.obs;
  final RxBool isUploadingAvatar = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final RxString uploadStatus = ''.obs;
  final Rx<ApiResponse<bool>> uploadImageRes = ApiResponse<bool>.completed(true).obs;

  void setPortFolioRes(ApiResponse<Map<String, dynamic>> res) {
    portFolioRes.value = res;
  }

  void setStockRes(ApiResponse<Map<String, dynamic>> res) {
    userStockRes.value = res;
  }

  void setStockAiRes(ApiResponse<Map<String, dynamic>> res) {
    stockAiRes.value = res;
  }

  void setUploadImageRes(ApiResponse<bool> res) {
    uploadImageRes.value = res;
  }

  void validateNguongMua(String text) {
    String value = text;
    if (value.isEmpty) {
      nguongmuaError.value = '';
    } else {
      final regex = RegExp(r'^\d+\.?\d*\s*-\s*\d+\.?\d*$');
      if (!regex.hasMatch(value)) {
        nguongmuaError.value = 'Sai định dạng. VD: 21.3 - 22.5';
      } else {
        nguongmuaError.value = '';
      }
    }
  }

  // Validate Ngưỡng bán (định dạng: số-số)
  void validateNguongBan(String text) {
    String value = text;
    if (value.isEmpty) {
      nguongbanError.value = '';
    } else {
      final regex = RegExp(r'^\d+\.?\d*\s*-\s*\d+\.?\d*$');
      if (!regex.hasMatch(value)) {
        nguongbanError.value = 'Sai định dạng. VD: 25 - 27';
      } else {
        nguongbanError.value = '';
      }
    }
  }

  // Validate Cắt lỗ (chỉ số)
  void validateCatLo(String text) {
    String value = text;
    if (value.isEmpty) {
      catloError.value = '';
    } else {
      final number = double.tryParse(value);
      if (number == null) {
        catloError.value = 'Chỉ được nhập số. VD: 20.8';
      } else {
        catloError.value = '';
      }
    }
  }

  // Validate %NAV (số + %)
  void validateNav(String text) {
    String value = text.trim();
    if (value.isEmpty) {
      navError.value = '';
    } else {
      // Cho phép: 0.9, 1.5, 10, 0.9%, 1.5%, 10%
      final regex = RegExp(r'^\d+(\.\d+)?%?$');
      if (!regex.hasMatch(value)) {
        navError.value = 'Sai định dạng. VD: 0.9% hoặc 0.9';
      } else {
        navError.value = '';
      }
    }
  }

  Future<void> _fetchGetItemPortFolio(RequestData req) async {
    setPortFolioRes(ApiResponse.loading());

    try {
      final data = await accessServerRepository.postData(req.toMap());
      image.value = data['image'];
      setPortFolioRes(ApiResponse.completed(data));

    } catch (e, s) {
      s.printError();
      setPortFolioRes(ApiResponse.error(e.toString()));

      // Hiển thị thông báo lỗi
      Get.snackbar(
        'Lỗi',
        'Không thể tải dữ liệu portfolio',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade800,
      );
    }
  }

  Future<void> _fetchGetStockPortFolio(RequestData req) async {
    setStockRes(ApiResponse.loading());

    try {
      final Map<String, dynamic> data = await accessServerRepository.postData(req.toMap());

      setStockRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setStockRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _fetchEditPortFolio(RequestData req, int id) async {
    try {
      final data = await accessServerRepository.postData(req.toMap());

      await categoryController.reloadData(id);
      await categoryListController.reloadAllData();

      Get.back();
      Get.snackbar(
        'Thành công',
        'Sửa danh mục thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );
    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> _fetchStockEdit(RequestData req, int id) async {
    try {
      final data = await accessServerRepository.postData(req.toMap());

      await handleGetStockPortFolio(id);
      await categoryController.handleGetStockPortFolio(id);
      Get.snackbar(
        'Thành công',
        'Sửa mã cổ phiếu thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );

    } catch(e, s) {
      s.printError();
    }
  }


  Future<void> _fetchGetStockAi(RequestData req, int id) async {
    setStockAiRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());
      print(data);
      setStockAiRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
    }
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

  Future<void> handleGetItemPortFolio(int id) async {
    RequestData requestData = RequestData(
      query: 'portfolio_detail',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    await _fetchGetItemPortFolio(requestData);
  }

  Future<void> handleGetStockPortFolio(int id) async {
    RequestData requestData = RequestData(
      query: 'portfolio_stock_list',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    await _fetchGetStockPortFolio(requestData);
  }

  Future<void> handleEditPortFolio(int id, String title, String description, String image, String fee, String limitFolower) async {
    RequestData requestData = RequestData(
      query: 'portfolio_edit',
      data: json.encode({
        'portfolio_id': id,
        'title': title,
        'description': description,
        'image': image,
        'fee': fee
      }),
    );

    await _fetchEditPortFolio(requestData, id);
  }

  Future<void> handleEditStock(int portfolio_id, int stock_id, String nguongmua, String nguongban, String catlo, String nav, String content) async {
    validateNguongMua(nguongmua);
    validateNguongBan(nguongban);
    validateCatLo(catlo);
    validateNav(nav);

    if(nguongmuaError.value == '' && nguongbanError.value == '' && catloError.value == '' && navError.value == '') {
      List<String> parts = nguongmua.split('-');
      double purchase_threshold_low = double.parse(parts[0].trim()) * 1000;
      double purchase_threshold_high = double.parse(parts[1].trim()) * 1000;

      List<String> parts2 = nguongban.split('-');
      double sell_threshold_low = double.parse(parts2[0].trim()) * 1000;
      double sell_threshold_high = double.parse(parts2[1].trim()) * 1000;

      String nav_percent = nav.replaceAll('%', '');

      RequestData requestData = RequestData(
        query: 'user_stock_edit',
        data: json.encode({
          'portfolio_id': portfolio_id,
          'stock_id': stock_id,
          'purchase_threshold_low': purchase_threshold_low,
          'purchase_threshold_high': purchase_threshold_high,
          'sell_threshold_low': sell_threshold_low,
          'sell_threshold_high': sell_threshold_high,
          'stop_loss_value': catlo,
          'nav_percent': nav_percent,
          'ghichu': content
        }),
      );

      await _fetchStockEdit(requestData, portfolio_id);
    }
  }

  Future<void> handleSetStockAi(int stock_id, String symbol) async {
    RequestData requestData = RequestData(
      query: 'stock_ai_suggest_value',
      data: json.encode({
        'stock_id': stock_id,
        'symbol': symbol,
      }),
    );

    await _fetchGetStockAi(requestData, stock_id);
  }
}