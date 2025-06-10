import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../database/table/token_table.dart';
import '../../models/table/token.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';
import '../../services/response/api_status.dart';
import '../app_controllers/user_controller.dart';
import '../login_views_controller/login/loginController.dart';

class HomeController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final Rx<ApiResponse<List<String>>> globalNotifyList =
      ApiResponse<List<String>>.completed(null).obs;

  final List<Map<String, dynamic>> tabItems = [
    {
      'title': 'Phổ biến',
      'filter': 'popular',
    },
    {
      'title': 'Tăng mạnh',
      'filter': 'highest',
    },
    {
      'title': 'Nhân tố mới',
      'filter': 'newest',
    },
  ];

  // Tạo map để lưu data cho từng tab
  final RxMap<String, List<dynamic>> tabDataMap = <String, List<dynamic>>{}.obs;
  final RxMap<String, ApiResponse<List<dynamic>>> tabApiResponseMap = <String, ApiResponse<List<dynamic>>>{}.obs;
  final RxMap<String, int> tabPageMap = <String, int>{}.obs;
  final RxMap<String, bool> tabLoadingMoreMap = <String, bool>{}.obs;
  final RxMap<String, bool> tabHasMoreMap = <String, bool>{}.obs;

  final RxInt currentIndex = 0.obs;
  int get currentIndexValue => currentIndex.value;
  String get currentFilter => tabItems[currentIndexValue]['filter'];

  PageController pageController = PageController(initialPage: 0);
  RxInt currentPage = 0.obs;

  void goToTab(int page) {
    currentPage.value = page;
    pageController.jumpToPage(page);
  }

  void animateToTab(int page) {
    currentPage.value = page;
    pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  void setGlobalNotifyListRes(ApiResponse<List<String>> res) {
    globalNotifyList.value = res;
  }

  void setTabData(String filter, List<dynamic> data, {bool append = false}) {
    if (append && tabDataMap.containsKey(filter)) {
      tabDataMap[filter] = [...tabDataMap[filter]!, ...data];
    } else {
      tabDataMap[filter] = data;
    }
  }

  void setTabApiResponse(String filter, ApiResponse<List<dynamic>> response) {
    tabApiResponseMap[filter] = response;
  }

  void setCurrentIndex(int index) {
    currentIndex.value = index;
    // Load data cho tab mới nếu chưa có
    String filter = tabItems[index]['filter'];
    if (!tabDataMap.containsKey(filter) || tabDataMap[filter]!.isEmpty) {
      fetchUserRanking(filter);
    }
  }

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  void initData() async {
    await fetchGetGlobalNotification();
    // Initialize tất cả tabs
    for (var item in tabItems) {
      String filter = item['filter'];
      tabDataMap[filter] = [];
      tabApiResponseMap[filter] = ApiResponse.completed([]);
      tabPageMap[filter] = 1;
      tabLoadingMoreMap[filter] = false;
      tabHasMoreMap[filter] = true;
    }
    // Load data cho tab đầu tiên
    fetchUserRanking(currentFilter);
  }

  Future<void> handleLogout() async {
    await TokensTable.getToken().then((value) async {
      if (value == null) return;
      Token token = Token(
        app_id: value.app_id,
        login_token: value.login_token,
        user_id: value.user_id,
        is_login: null,
      );
      await TokensTable.update(token: token);

      UserController userController = Get.find<UserController>();
      userController.setLogin(false);

      LoginController loginController = Get.find<LoginController>();
      loginController.loadSavedCredentials();
      Get.offAllNamed(Routes.login);
    });
  }

  Future<void> fetchGetGlobalNotification() async {
    setGlobalNotifyListRes(ApiResponse.loading());
    RequestData requestData = RequestData(
        query: 'get_global_notification', data: jsonEncode({})
    );

    try {
      final List<dynamic> data = await accessServerRepository.postData(requestData.toMap());

      List<String> notifyTitles = data
          .map((item) => item['title']?.toString() ?? '')
          .where((title) => title.isNotEmpty)
          .toList();

      setGlobalNotifyListRes(ApiResponse.completed(notifyTitles));
    } catch(e, s) {
      s.printError();
      setGlobalNotifyListRes(ApiResponse.completed(null));
    }
  }

  Future<void> fetchUserRanking(String filter, {bool loadMore = false}) async {
    // Nếu đang loading more thì không cho phép gọi lại
    if (loadMore && tabLoadingMoreMap[filter] == true) return;

    // Nếu không còn data để load more
    if (loadMore && tabHasMoreMap[filter] == false) return;

    try {
      if (loadMore) {
        tabLoadingMoreMap[filter] = true;
      } else {
        setTabApiResponse(filter, ApiResponse.loading());
        tabPageMap[filter] = 1;
      }

      int currentPage = tabPageMap[filter] ?? 1;

      Map<String, dynamic> requestPayload = {
        'page': currentPage,
        'sort': filter,
      };

      RequestData requestData = RequestData(
        query: 'user_ranking',
        data: jsonEncode(requestPayload),
      );


      final List<dynamic> response = await accessServerRepository.postData(requestData.toMap());


      if (response.isNotEmpty) {
        setTabData(filter, response, append: loadMore);
        setTabApiResponse(filter, ApiResponse.completed(tabDataMap[filter]));

        // Tăng page number cho lần load more tiếp theo
        tabPageMap[filter] = currentPage + 1;

        // Kiểm tra xem còn data để load không (giả sử nếu response < 20 items thì hết data)
        if (response.length < 10) {
          tabHasMoreMap[filter] = false;
        }
      } else {
        // Không có data mới
        tabHasMoreMap[filter] = false;
        if (!loadMore) {
          setTabApiResponse(filter, ApiResponse.completed([]));
        }
      }

    } catch(e, s) {
      print('Error fetching user ranking: $e');
      s.printError();
      if (!loadMore) {
        setTabApiResponse(filter, ApiResponse.error(e.toString()));
      }
    } finally {
      if (loadMore) {
        tabLoadingMoreMap[filter] = false;
      }
    }
  }

  // Method để refresh data của tab hiện tại
  Future<void> refreshCurrentTab() async {
    await fetchUserRanking(currentFilter);
  }

  // Method để load more data của tab hiện tại
  Future<void> loadMoreCurrentTab() async {
    await fetchUserRanking(currentFilter, loadMore: true);
  }

  // Getter để lấy data của tab hiện tại
  List<dynamic> get currentTabData => tabDataMap[currentFilter] ?? [];

  ApiResponse<List<dynamic>> get currentTabApiResponse =>
      tabApiResponseMap[currentFilter] ?? ApiResponse.completed([]);

  bool get isLoadingMore => tabLoadingMoreMap[currentFilter] ?? false;

  bool get hasMoreData => tabHasMoreMap[currentFilter] ?? true;
}