import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/home_controllers/category_views/sort_controller.dart';
import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import 'package:flutter/material.dart';

import '../../../services/response/api_status.dart';

class PortfolioCreateController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final UserController userController = Get.find<UserController>();
  final SortController sortController = Get.put(SortController());

  final List<Map<String, dynamic>> tabItems = [
    {
      'title': 'Tất cả',
      'type': '',
    },
    {
      'title': 'Mới nhất',
      'type': 'newest',
    },
  ];

  //sort
  final RxBool checkFollow = false.obs;
  final RxBool checkRating = false.obs;
  final RxBool checkProfit = false.obs;
  final RxString sort = ''.obs;

  //search
  final RxString key = ''.obs;
  final RxBool checkTabFollow = false.obs;

  final RxMap<String, List<dynamic>> tabDataMap = <String, List<dynamic>>{}.obs;
  final RxMap<String, ApiResponse<List<dynamic>>> tabApiResponseMap =
      <String, ApiResponse<List<dynamic>>>{}.obs;
  final RxMap<String, int> tabPageMap = <String, int>{}.obs;
  final RxMap<String, bool> tabLoadingMoreMap = <String, bool>{}.obs;
  final RxMap<String, bool> tabHasMoreMap = <String, bool>{}.obs;

  // Thêm ScrollController cho mỗi tab
  final RxMap<String, ScrollController> tabScrollControllers =
      <String, ScrollController>{}.obs;

  final RxInt currentIndex = 0.obs;
  int get currentIndexValue => currentIndex.value;
  String get currentFilter => tabItems[currentIndexValue]['type'];


  // Thêm flag để track việc initialization
  final RxBool _isInitialized = false.obs;
  bool get isInitialized => _isInitialized.value;



  @override
  void onInit() {
    super.onInit();
    // Đảm bảo chỉ init một lần
    if (!_isInitialized.value) {
      initData();
    }
  }

  @override
  void onClose() {
    // Dispose tất cả scroll controllers
    for (var controller in tabScrollControllers.values) {
      controller.dispose();
    }
    tabScrollControllers.clear();

    super.onClose();
  }

  // Method để clean up controllers khi cần thiết
  void cleanupScrollControllers() {
    for (var entry in tabScrollControllers.entries) {
      if (entry.value.hasClients) {
        // Remove all listeners trước khi dispose
        entry.value.removeListener(() {});
      }
    }
  }

  void initData() async {
    if (_isInitialized.value) return; // Prevent double initialization

    try {
      // Initialize tất cả tabs
      for (var item in tabItems) {
        String type = item['type'];
        tabDataMap[type] = [];
        tabApiResponseMap[type] = ApiResponse.completed([]);
        tabPageMap[type] = 1;
        tabLoadingMoreMap[type] = false;
        tabHasMoreMap[type] = true;

        // Tạo ScrollController cho mỗi tab
        tabScrollControllers[type] = ScrollController();
        // _setupScrollListener(type);
      }

      _isInitialized.value = true;

      // Load data cho tab đầu tiên
      await fetchPortfolioCreate(currentFilter);
    } catch (e) {
      print('Error in initData: $e');
    }
  }

  void _setupScrollListener(String type) {
    final controller = tabScrollControllers[type];
    if (controller == null) return;

    controller.addListener(() {
      if (controller.position.pixels >=
          controller.position.maxScrollExtent - 200) {
        if (!isLoadingMoreForFilter(type) && hasMoreDataForFilter(type)) {
          loadMoreForFilter(type);
        }
      }
    });
  }

  void setTabData(String type, List<dynamic> data, {bool append = false}) {
    if (append && tabDataMap.containsKey(type)) {
      List<dynamic> currentData = List.from(tabDataMap[type] ?? []);

      for (var newItem in data) {
        bool isDuplicate = currentData.any((existingItem) =>
        existingItem['id'] == newItem['id']
        );

        if (!isDuplicate) {
          currentData.add(newItem);
        }
      }

      tabDataMap[type] = currentData;
    } else {
      tabDataMap[type] = List.from(data);
    }
  }

  void setTabApiResponse(String type, ApiResponse<List<dynamic>> response) {
    tabApiResponseMap[type] = response;
  }



  void setCurrentIndex(int index) {
    if (currentIndex.value != index) {
      // Cập nhật index trước
      currentIndex.value = index;
      String type = tabItems[index]['type'];

      // Kiểm tra xem tab này đã có data chưa
      bool needFetchData = !tabDataMap.containsKey(type) ||
          (tabDataMap[type]!.isEmpty &&
              tabApiResponseMap[type]?.status != Status.loading);

      if (needFetchData) {
        fetchPortfolioCreate(type);
      }
    }
  }

  Future<void> fetchPortfolioCreate(String type, {bool loadMore = false}) async {
    // Kiểm tra điều kiện để tránh duplicate calls
    if (!_isInitialized.value && !loadMore) {
      return;
    }

    // Nếu đang loading more thì không cho phép gọi lại
    if (loadMore && (tabLoadingMoreMap[type] == true)) {
      return;
    }

    // Nếu không còn data để load more
    if (loadMore && (tabHasMoreMap[type] == false)) {
      return;
    }

    // Kiểm tra nếu đã có API call đang chạy cho type này
    if (!loadMore && tabApiResponseMap[type]?.status == Status.loading) {
      return;
    }

    try {
      if (loadMore) {
        tabLoadingMoreMap[type] = true;
        print('Set loading more = true for type: $type');
      } else {
        setTabApiResponse(type, ApiResponse.loading());
        tabPageMap[type] = 1;
        tabHasMoreMap[type] = true; // Reset hasMore khi fetch mới
      }

      int currentPage = tabPageMap[type] ?? 1;

      Map<String, dynamic> requestPayload = {
        'key': key.value,
        'page': currentPage,
        'type': type,
        'sort': sort.value,
        'owner_id': '${userController.userRes.value.data!.id}',
        'filter': sortController.filterData.value
      };

      RequestData requestData = RequestData(
        query: 'portfolio_list',
        data: jsonEncode(requestPayload),
      );

      final List<dynamic> response =
      await accessServerRepository.postData(requestData.toMap());

      // Kiểm tra xem response có hợp lệ không
      if (response.isNotEmpty) {
        setTabData(type, response, append: loadMore);
        setTabApiResponse(type, ApiResponse.completed(tabDataMap[type]));

        // Tăng page number cho lần load more tiếp theo
        tabPageMap[type] = currentPage + 1;

        // Kiểm tra xem còn data để load không
        if (response.length < 10) {
          tabHasMoreMap[type] = false;
        } else {
          tabHasMoreMap[type] = true;
        }
      } else {
        // Không có data mới
        tabHasMoreMap[type] = false;
        if (!loadMore) {
          setTabApiResponse(type, ApiResponse.completed(tabDataMap[type] ?? []));
        }
      }
    } catch (e, s) {
      s.printError();
      if (!loadMore) {
        setTabApiResponse(type, ApiResponse.error(e.toString()));
      }
      // Set hasMore = false khi có lỗi để tránh retry liên tục
      tabHasMoreMap[type] = false;
    } finally {
      if (loadMore) {
        tabLoadingMoreMap[type] = false;
        print('Set loading more = false for type: $type');
      }
    }
  }



  // Method để refresh data của tab hiện tại
  Future<void> refreshCurrentTab() async {
    if (!_isInitialized.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        initData();
      });
      return;
    }

    print('Refreshing current tab: $currentFilter');
    tabHasMoreMap[currentFilter] = true; // Reset hasMore khi refresh
    tabPageMap[currentFilter] = 1; // Reset page
    await fetchPortfolioCreate(currentFilter);
  }

  // Method để load more data của tab hiện tại
  Future<void> loadMoreCurrentTab() async {
    print('Load more current tab: $currentFilter');
    await fetchPortfolioCreate(currentFilter, loadMore: true);
  }

  // Load more cho type cụ thể (cho scroll listener)
  Future<void> loadMoreForFilter(String type) async {
    print('Load more for type: $type');
    await fetchPortfolioCreate(type, loadMore: true);
  }



  // Getter để lấy data của tab hiện tại
  List<dynamic> get currentTabData => tabDataMap[currentFilter] ?? [];

  ApiResponse<List<dynamic>> get currentTabApiResponse =>
      tabApiResponseMap[currentFilter] ?? ApiResponse.completed([]);

  bool get isLoadingMore => tabLoadingMoreMap[currentFilter] ?? false;

  bool get hasMoreData => tabHasMoreMap[currentFilter] ?? true;

  // Helper methods cho specific type
  bool isLoadingMoreForFilter(String type) =>
      tabLoadingMoreMap[type] ?? false;
  bool hasMoreDataForFilter(String type) => tabHasMoreMap[type] ?? true;
  List<dynamic> getDataForFilter(String type) => tabDataMap[type] ?? [];

  // Get ScrollController cho tab hiện tại
  ScrollController? get currentScrollController =>
      tabScrollControllers[currentFilter];

  int getItemCount(String type) {
    final data = getDataForFilter(type);
    return data.length; // Bỏ logic thêm loading item ở đây
  }

  int get currentItemCount => getItemCount(currentFilter);

  bool isLoadingIndex(String type, int index) {
    final data = getDataForFilter(type);
    final hasMore = hasMoreDataForFilter(type);
    final isLoadingMore = isLoadingMoreForFilter(type);

    return index == data.length && (hasMore || isLoadingMore);
  }

  bool isCurrentLoadingIndex(int index) => isLoadingIndex(currentFilter, index);

  void triggerLoadMore() {
    if (!isLoadingMore && hasMoreData) {
      loadMoreCurrentTab();
    }
  }

  void resetAllTabs() {
    for (var item in tabItems) {
      String type = item['type'];
      tabDataMap[type] = [];
      tabPageMap[type] = 1;
      tabHasMoreMap[type] = true;
      tabLoadingMoreMap[type] = false;
      // Reset API response status
      tabApiResponseMap[type] = ApiResponse.completed([]);
    }
  }

  void changeSort() {
    // Reset và reload tất cả tabs
    resetAllTabs();

    // Fetch lại data cho tab hiện tại với sort mới
    fetchPortfolioCreate(currentFilter);
  }

  // Method để lấy thông tin debug
  Map<String, dynamic> getTabDebugInfo(String type) {
    return {
      'type': type,
      'dataCount': getDataForFilter(type).length,
      'currentPage': tabPageMap[type],
      'hasMore': hasMoreDataForFilter(type),
      'isLoadingMore': isLoadingMoreForFilter(type),
      'apiStatus': tabApiResponseMap[type]?.status.toString(),
    };
  }

  Map<String, dynamic> get currentTabDebugInfo =>
      getTabDebugInfo(currentFilter);
}