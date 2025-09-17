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
import '../home_controllers/category_views/portfolio_create_controller.dart';

class StockAddController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final CategoryController categoryController = Get.find<CategoryController>();
  final CategoryListController categoryListController = Get.find<CategoryListController>();
  final CategoryEditController categoryEditController = Get.put(CategoryEditController());
  final PortfolioCreateController portfolioCreateController = Get.put(PortfolioCreateController());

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
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (Get.isSnackbarOpen) {
          Get.closeCurrentSnackbar();
        }

        // Navigation với delay để tránh conflict
        await Future.delayed(const Duration(milliseconds: 200));

        // Safe navigation back
        if (Get.context != null && Navigator.canPop(Get.context!)) {
          Get.back();

          await Future.delayed(const Duration(milliseconds: 100));

          if (Get.context != null && Navigator.canPop(Get.context!)) {
            Get.back();
          }
        }

        // Refresh controllers sau navigation với delay
        await Future.delayed(const Duration(milliseconds: 300));

        try {
          if (Get.isRegistered<PortfolioCreateController>()) {
            final portfolioController = Get.find<PortfolioCreateController>();
            if (portfolioController.isInitialized) {
              await portfolioController.refreshCurrentTab();
            }
          }
        } catch (e) {
          print('Error refreshing PortfolioCreateController: $e');
        }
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