import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_list_controller.dart';
import 'package:gfin/models/portfolio/portfolio.dart';
import 'dart:convert';

import '../../../app/routes.dart';
import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../utils/colorApp.dart';
import '../../app_controllers/app_data_controller.dart';
import 'category_follow_controller.dart';

class CategoryController extends GetxController {
  AppDataController appDataController = Get.put(AppDataController());
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final CategoryFollowController categoryFollowController = Get.put(CategoryFollowController());
  final CategoryListController categoryListController = Get.put(CategoryListController());

  final Rx<ApiResponse<Map<String, dynamic>>> portFolioRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> portFolioByIdRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> userPortFolioRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> userStockRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> statisticalsRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  late List<int> stockIds = <int>[];
  var buttonStates = <int, Map<String, dynamic>>{}.obs;

  final RxList<dynamic> statisticals1 = [].obs;
  final RxList<dynamic> statisticals2 = [].obs;

  Future<void> initData(int id) async {
    await handleGetUserPortFolio(id);
  }

  // New method to load stock data separately
  Future<void> loadStockData() async {
    if(portFolioRes.value.data?['id'] != null) {
      await handleGetStockPortFolio(portFolioRes.value.data?['id']);
    }
  }

  void setPortFolioRes(ApiResponse<Map<String, dynamic>> res) {
    portFolioRes.value = res;
    update();
  }

  void setPortfolioByIdRes(ApiResponse<Map<String, dynamic>> res) {
    portFolioByIdRes.value = res;
  }

  void setUserPortFolioRes(ApiResponse<Map<String, dynamic>> res) {
    userPortFolioRes.value = res;
    update();
  }

  void setStockRes(ApiResponse<Map<String, dynamic>> res) {
    userStockRes.value = res;
  }

  void setStatisticalsRes(ApiResponse<Map<String, dynamic>> res) {
    statisticalsRes.value = res;
  }

  void updateButtonState(int id, {required bool isFollowing, required bool isAdmin}) {
    buttonStates[id] = {
      'color': isFollowing ? ColorApp.backgroundPurple : ColorApp.main,
      'icon': isFollowing ? 'assets/icons/tick-circle.svg' : 'assets/icons/add.svg',
      'text': isFollowing ? "Đã theo dõi" : "Theo dõi",
      'colorText': isFollowing ? ColorApp.textGrey3 : Colors.white,
    };
    update();
  }

  dynamic getButtonProperty({int? id, int? total, int? limit, required String type, bool isAdmin = false, bool isDetail = false}) {
    //check admin
    if(isAdmin) {
      switch (type) {
        case 'text': return  isDetail ? "Sửa" : "Chi tiết";
        case 'icon': return 'assets/icons/edit.svg';
        case 'color': return ColorApp.main;
        case 'colorText': return Colors.white;
      }
    }

    // Check total == limit first

    if(appDataController.appDataRes.value.data?.followingPortfolio != null && appDataController.appDataRes.value.data!.followingPortfolio.contains(id)) {
      switch (type) {
        case 'text': return "Đã theo dõi";
        case 'icon': return 'assets/icons/tick-circle.svg';
        case 'color': return ColorApp.backgroundPurple;
        case 'colorText': return ColorApp.textGrey3;
      }
    } else {
      if (total == limit) {
        switch (type) {
          case 'text': return "Hết slot";
          case 'icon': return 'assets/icons/bell-ring-2.svg';
          case 'color': return ColorApp.backgroundGrey6;
          case 'colorText': return ColorApp.textGrey3;
        }
      }
      switch (type) {
        case 'text': return "Theo dõi";
        case 'icon': return 'assets/icons/add.svg';
        case 'color': return ColorApp.main;
        case 'colorText': return Colors.white;
      }
    }
  }



  Future<void> _fetchGetItemPortFolio(RequestData req) async {
    setPortFolioRes(ApiResponse.loading());

    try {
      final data = await accessServerRepository.postData(req.toMap());
      setPortFolioRes(ApiResponse.completed(data));

      await initData(data['owner_id']);
      await handleGetStockPortFolio(data['id']);

      // Get.toNamed(Routes.categoryInfo);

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

  Future<void> _fetchGetUserPortFolio(RequestData req) async {
    setUserPortFolioRes(ApiResponse.loading());

    try {
      final Map<String, dynamic> data = await accessServerRepository.postData(req.toMap());

      setUserPortFolioRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setUserPortFolioRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _fetchGetStockPortFolio(RequestData req) async {
    setStockRes(ApiResponse.loading());

    try {
      final Map<String, dynamic> data = await accessServerRepository.postData(req.toMap());

      if (data['data'] != null && data['data'] is List) {
        List<dynamic> portfolioList = data['data'];
        stockIds = portfolioList.map((item) => item['id'] as int).toList();
      }

      setStockRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
      setStockRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _fetchFollowPortfolio(RequestData req, int id) async {
    try {
      Map<String, dynamic> data = await accessServerRepository.postData(req.toMap());

      categoryFollowController.addPortfolioToUnpinned(id);


      update();
      Get.snackbar(
        'Thành công',
        'Đã theo dõi danh mục!',
        backgroundColor: Colors.green.shade100,
      );
    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> _fetchUnFollowPortfolio(RequestData req, int id) async {
    try {
      final List<dynamic> data = await accessServerRepository.postData(req.toMap());

      bool removed = appDataController.appDataRes.value.data!.followingPortfolio.remove(id);

      categoryFollowController.pinnedItemsView.removeWhere((item) => item['id'] == id);
      categoryFollowController.pinnedItems.removeWhere((item) => item['id'] == id);
      categoryFollowController.unpinnedItems.removeWhere((item) => item['id'] == id);

      categoryFollowController.portfolioFollowRes.value.data?.removeWhere((item) => item['id'] == id);

      if (categoryFollowController.portfolioFollowRes.value.data != null) {
        List<dynamic> updatedData = List.from(categoryFollowController.portfolioFollowRes.value.data!);
        updatedData.removeWhere((item) => item['id'] == id);
        categoryFollowController.setPortfolioFollowRes(ApiResponse.completed(updatedData));
      }


      categoryListController.decrementTotalFollowers(id);

      appDataController.appDataRes.refresh();

      if(removed) {
        Get.snackbar(
          'Thành công',
          'Đã bỏ theo dõi danh mục!',
          backgroundColor: Colors.green.shade100,
        );
      } else {
        Get.snackbar(
          'Lỗi',
          'Không bỏ theo dõi danh mục được!',
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade800,
        );
      }

    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> _fetchGetPortfolioById(RequestData req) async {
    setPortfolioByIdRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());
      setPortfolioByIdRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
      setPortfolioByIdRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _fetchGetStatisticals(RequestData req) async {
    setStatisticalsRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());

      statisticals1.value = [
        {
          'title': 'Tỷ lệ giao dịch có lãi',
          'number': data['profit_order_percent'] ?? 'N/A',
          'type': 1
        },
        {
          'title': '%Lợi nhuận/năm',
          'number': data['profit_loss_this_year_txt'] ?? 'N/A',
          'type': (data['profit_loss_this_year'] ?? 0) > 0 ? 2 : 3
        },
        {
          'title': 'Tỷ lệ lãi bình quân',
          'number': data['profit_avg'] ?? '0%',
          'type': 2
        },
        {
          'title': 'Tỷ lệ lỗ bình quân',
          'number': data['loss_avg'] ?? '0%',
          'type': 3
        },
        {
          'title': 'Tổng số giao dịch',
          'number': data['total_orders'] ?? 0,
          'type': 1
        },
        {
          'title': 'Thời gian nắm giữ',
          'number': data['current_longest_holding_period'] ?? '0 ngày',
          'type': 1
        },
      ];

      statisticals2.value = [
        {
          'title': 'CP lãi cao nhất',
          'number': data['most_profit_stock_value_percent'] ?? '0%',
          'code': data['most_profit_stock'] ?? '',
          'type': 2
        },
        {
          'title': 'CP lỗ cao nhất',
          'number': data['most_loss_stock_value_percent'] ?? '0%',
          'code': data['most_loss_stock'] ?? '',
          'type': 3
        },
        {
          'title': 'CP nắm giữ lâu nhất',
          'number': data['longest_holding_day'] ?? '0 ngày',
          'code': data['longest_holding_stock'] ?? '',
          'type': 1
        },
        {
          'title': 'CP nắm giữ ngắn nhất',
          'number': data['shortest_holding_day'] ?? '0 ngày',
          'code': data['shortest_holding_stock'] ?? '',
          'type': 1
        },
      ];

      setStatisticalsRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
      setStatisticalsRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> handleGetItemPortFolio(int id) async {
    RequestData requestData = RequestData(
      query: 'portfolio_detail',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    handleGetStatisticals(id);

    await _fetchGetItemPortFolio(requestData);
  }

  Future<void> handleGetUserPortFolio(int id) async {
    RequestData requestData = RequestData(
      query: 'user_detail',
      data: json.encode({
        'user_id': id
      }),
    );

    await _fetchGetUserPortFolio(requestData);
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

  Future<void> handleFollowPortfolio(int id) async {
    RequestData requestData = RequestData(
      query: 'following_portfolio_add',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    await _fetchFollowPortfolio(requestData, id);
  }

  Future<void> handleUnFollowPortfolio(int id) async {
    RequestData requestData = RequestData(
      query: 'unfollow_portfolio',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    await _fetchUnFollowPortfolio(requestData, id);
  }

  Future<void> handleGetPortfolioById(int id) async {
    RequestData requestData = RequestData(
      query: 'portfolio_detail',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    await _fetchGetPortfolioById(requestData);
  }

  Future<void> handleGetStatisticals(int id) async {
    RequestData requestData = RequestData(
      query: 'portfolio_statistic',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    await _fetchGetStatisticals(requestData);
  }

  Future<void> reloadData(int id) async {
    RequestData requestData = RequestData(
      query: 'portfolio_detail',
      data: json.encode({
        'portfolio_id': id
      }),
    );

    setPortFolioRes(ApiResponse.loading());

    try {
      final data = await accessServerRepository.postData(requestData.toMap());
      await handleGetStockPortFolio(id);
      setPortFolioRes(ApiResponse.completed(data));

      update();

    } catch(e, s) {
      s.printError();
    }
  }

  // Thêm method để reset data khi cần
  void resetData() {
    portFolioRes.value = ApiResponse<Map<String, dynamic>>.completed(null);
    userPortFolioRes.value = ApiResponse<Map<String, dynamic>>.completed(null);
    userStockRes.value = ApiResponse<Map<String, dynamic>>.completed(null);
  }
}