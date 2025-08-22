import 'dart:convert';


import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gfin/controllers/ai_controllers/category_edit_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_list_controller.dart';
import 'package:gfin/controllers/home_controllers/home_controller.dart';
import '../../models/login/request_data.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class StockAddController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final CategoryController categoryController = Get.find<CategoryController>();
  final CategoryListController categoryListController = Get.find<CategoryListController>();
  final CategoryEditController categoryEditController = Get.put(CategoryEditController());

  final Rx<ApiResponse<List<dynamic>>> stockAddRes = ApiResponse<List<dynamic>>.completed(null).obs;

  void setStockAddRes(ApiResponse<List<dynamic>> res) {
    stockAddRes.value = res;
  }

  Future<void> _fetchStockAdd(RequestData req, int id, bool checkEdit) async {
    setStockAddRes(ApiResponse.loading());
    try {
      final List<dynamic> data = await accessServerRepository.postData(req.toMap());

      Get.snackbar(
        'Thành công',
        'Thêm mã thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );

      setStockAddRes(ApiResponse.completed(data));

      // Get.until((route) => route.settings.name == '/home');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (Get.isSnackbarOpen) {
          Get.closeCurrentSnackbar();
        }
        Future.delayed(Duration(milliseconds: 200), () {
          Get.back();
          Get.back();
        });
      });

      if(checkEdit) {
        categoryEditController.handleGetStockPortFolio(id);
      }

      categoryController.handleGetStockPortFolio(id);
      categoryListController.reloadAllData();

    } catch(e, s) {
      s.printError();
      setStockAddRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> handleStockAdd(int id, List<String> stockIds, {bool checkEdit = false}) async {
    RequestData requestData = RequestData(
      query: 'user_stock_add',
      data: json.encode({
        'portfolio_id': id,
        'stock_ids': stockIds
      }),
    );

    await _fetchStockAdd(requestData, id, checkEdit);
  }
}