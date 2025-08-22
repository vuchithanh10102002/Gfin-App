import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/ai_controllers/category_edit_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_list_controller.dart';

import '../../models/login/request_data.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';
import '../home_controllers/category_views/portfolio_create_controller.dart';



class CategoryDeleteController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final PortfolioCreateController portfolioCreateController = Get.put(PortfolioCreateController());
  final CategoryController categoryController = Get.find<CategoryController>();
  final CategoryEditController categoryEditController = Get.put(CategoryEditController());
  final CategoryListController categoryListController = Get.find<CategoryListController>();

  final Rx<ApiResponse<Map<String, dynamic>>> portfolioDeleteRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  void setPortfolioDeleteRes(ApiResponse<Map<String, dynamic>> res) {
    portfolioDeleteRes.value = res;
  }

  Future<void> _fetchPortfolioDelete(RequestData req) async {
    setPortfolioDeleteRes(ApiResponse.loading());
    try {
      final Map<String, dynamic> data = await accessServerRepository.postData(req.toMap());

      Get.snackbar(
        'Thành công',
        'Xóa danh mục thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );

      setPortfolioDeleteRes(ApiResponse.completed(data));
      portfolioCreateController.refreshCurrentTab();
    } catch(e, s) {
      s.printError();
      setPortfolioDeleteRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _fetchPortfolioDeleteFromUser(RequestData req, int portfolioId) async {
    setPortfolioDeleteRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());

      Get.snackbar(
        'Thành công',
        'Xóa danh mục thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );

      await categoryController.handleGetStockPortFolio(portfolioId);
      await categoryEditController.handleGetStockPortFolio(portfolioId);
      await categoryListController.reloadAllData();
      // setPortfolioDeleteRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
      setPortfolioDeleteRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> handlePortfolioDelete(int id) async {
    RequestData requestData = RequestData(
      query: 'portfolio_delete',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    await _fetchPortfolioDelete(requestData);
  }

  Future<void> handlePortfolioDeleteFromUser(int stockId, int portfolioId) async {
    RequestData requestData = RequestData(
      query: 'user_stock_delete',
      data: json.encode({
        'portfolio_id': portfolioId,
        'stock_id': stockId
      }),
    );

    await _fetchPortfolioDeleteFromUser(requestData, portfolioId);
  }
}