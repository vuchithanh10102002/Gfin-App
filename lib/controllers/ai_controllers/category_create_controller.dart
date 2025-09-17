import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_controller.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_create_controller.dart';
import '../../configs/configs.dart';
import '../../models/login/request_data.dart';
import '../../models/upload/upload_file_model.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';
import 'package:gfin/controllers/home_controllers/home_controller.dart';

class CategoryCreateController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final CategoryController categoryController = Get.find<CategoryController>();
  final HomeController homeController = Get.find<HomeController>();
  final PortfolioCreateController portfolioCreateController = Get.put(PortfolioCreateController());

  final Rx<ApiResponse<List<dynamic>>> stockListRes =
      ApiResponse<List<dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> portfolioRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final RxString key = ''.obs;
  final RxBool checkData = false.obs;
  final RxList<String> selectedStock = <String>[].obs;
  final RxList<dynamic> selectedItemStocks = <dynamic>[].obs;
  final RxList<String> keyMap = <String>[].obs;
  final RxList<dynamic> listMes = <dynamic>[].obs;

  //image
  final Rx<String> image = ''.obs;
  final RxBool isUploadingAvatar = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final RxString uploadStatus = ''.obs;
  final Rx<ApiResponse<bool>> uploadImageRes = ApiResponse<bool>.completed(true).obs;


  @override
  void onInit() {
    super.onInit();
    initData();
  }

  void initData() async {
  }

  void setStockListRes(ApiResponse<List<dynamic>> res) {
    stockListRes.value = res;
  }

  void setPortfolioRes(ApiResponse<Map<String, dynamic>> res) {
    portfolioRes.value = res;
  }

  void setUploadImageRes(ApiResponse<bool> res) {
    uploadImageRes.value = res;
  }

  Future<void> _fetchStockGenerate(RequestData req) async {
    setStockListRes(ApiResponse.loading());
    try {
      final List<dynamic> data = await accessServerRepository.postData(req.toMap());
      keyMap.add(key.value);
      checkData.value = true;
      listMes.add(key.value);
      listMes.add(data);

      key.value = '';


      setStockListRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
      setStockListRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _fetchPorfolioAdd(RequestData req) async {
    setPortfolioRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());

      // categoryController.handleGetItemPortFolio(data);
      checkData.value = false;
      keyMap.clear();

      Get.snackbar(
        'Thành công',
        'Thêm mới danh mục thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );

      Get.toNamed('/home');
      homeController.currentPage.value = 2;
      homeController.pageController = PageController(initialPage: 2);
      portfolioCreateController.refreshCurrentTab();
    } catch(e, s) {
      s.printError();
      setPortfolioRes(ApiResponse.error(e.toString()));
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

  Future<void> handleGetStock(String key, [List<int> stockIds = const [], int? commandId]) async {
    RequestData requestData = RequestData(
      query: 'stock_generate',
      data: json.encode({
        'key': key,
        'selected_symbols': stockIds,
        'command_id': commandId
      }),
    );

    await _fetchStockGenerate(requestData);
  }

  Future<void> handlePortfolioAdd(String title, String fee, String des) async {
    RequestData requestData = RequestData(
      query: 'portfolio_add',
      data: json.encode({
        'title': title,
        'description': des,
        'fee': fee,
        'image': image.value,
        'stock_ids': selectedStock
      }),
    );

    await _fetchPorfolioAdd(requestData);
  }


}