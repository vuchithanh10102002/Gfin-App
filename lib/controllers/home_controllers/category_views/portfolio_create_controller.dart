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
  final AccessServerRepository accessServerRepository =
      AccessServerRepository();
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

  // Efficiency
  final RxInt _currentIndexEfficiency = 0.obs;
  final RxBool _isExpandedEfficiency = false.obs;
  final Rx<ApiResponse<Map<String, dynamic>>> efficiencyRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;
  final RxBool _isLoadingMoreEfficiency = false.obs;
  final RxInt _efficiencyPage = 1.obs;
  final RxBool _efficiencyHasMore = true.obs;
  final RxList<dynamic> _efficiencyPortfolios = <dynamic>[].obs;

  // ScrollController cho efficiency
  final Rx<ScrollController?> _efficiencyScrollController =
      Rx<ScrollController?>(null);

  // Getters
  int get currentIndexEfficiency => _currentIndexEfficiency.value;
  bool get isExpandedEfficiency => _isExpandedEfficiency.value;
  bool get isLoadingEfficiency =>
      efficiencyRes.value.status == Status.loading ||
      _isLoadingMoreEfficiency.value;
  bool get isLoadingMoreEfficiency => _isLoadingMoreEfficiency.value;
  bool get efficiencyHasMore => _efficiencyHasMore.value;
  List<dynamic> get efficiencyPortfolios => _efficiencyPortfolios;
  ScrollController? get efficiencyScrollController =>
      _efficiencyScrollController.value;

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  @override
  void onClose() {
    // Dispose tất cả scroll controllers
    for (var controller in tabScrollControllers.values) {
      controller.dispose();
    }
    // Dispose efficiency scroll controller
    _efficiencyScrollController.value?.dispose();
    super.onClose();
  }

  void initData() async {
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
      _setupScrollListener(type);
    }

    // Initialize ScrollController cho efficiency
    _efficiencyScrollController.value = ScrollController();

    // Load data cho tab đầu tiên
    fetchPortfolioCreate(currentFilter);
  }

  void _setupScrollListener(String type) {
    tabScrollControllers[type]?.addListener(() {
      final controller = tabScrollControllers[type]!;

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

  void setEfficiencyRes(ApiResponse<Map<String, dynamic>> res) {
    efficiencyRes.value = res;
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
    // Nếu đang loading more thì không cho phép gọi lại
    if (loadMore && (tabLoadingMoreMap[type] == true)) {
      print('Already loading more for type: $type');
      return;
    }

    // Nếu không còn data để load more
    if (loadMore && (tabHasMoreMap[type] == false)) {
      print('No more data for type: $type');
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

      if (response.isNotEmpty) {
        setTabData(type, response, append: loadMore);
        setTabApiResponse(type, ApiResponse.completed(tabDataMap[type]));

        // Tăng page number cho lần load more tiếp theo
        tabPageMap[type] = currentPage + 1;

        // Kiểm tra xem còn data để load không (điều chỉnh số lượng tối thiểu)
        if (response.length < 10) {
          tabHasMoreMap[type] = false;
          print('No more data available for type: $type');
        } else {
          tabHasMoreMap[type] = true;
        }
      } else {
        // Không có data mới
        tabHasMoreMap[type] = false;
        print('Empty response for type: $type');
        if (!loadMore) {
          setTabApiResponse(type, ApiResponse.completed([]));
        }
      }
    } catch (e, s) {
      print('Error fetching portfolio data: $e');
      s.printError();
      if (!loadMore) {
        setTabApiResponse(type, ApiResponse.error(e.toString()));
      }
    } finally {
      if (loadMore) {
        tabLoadingMoreMap[type] = false;
        print('Set loading more = false for type: $type');
      }
    }
  }

  Future<void> fetchPortfolioEfficiency({bool loadMore = false}) async {
    if (loadMore && _isLoadingMoreEfficiency.value) {
      print('Already loading more efficiency data');
      return;
    }

    if (loadMore && !_efficiencyHasMore.value) {
      print('No more efficiency data to load');
      return;
    }

    try {
      int currentPage = loadMore ? _efficiencyPage.value : 1;

      if (loadMore) {
        _isLoadingMoreEfficiency.value = true;
      } else {
        setEfficiencyRes(ApiResponse.loading());
        _efficiencyPage.value = 1;
        _efficiencyHasMore.value = true;
      }

      RequestData requestData = RequestData(
          query: 'portfolio_efficiency',
          data: jsonEncode({'page': currentPage}));

      final Map<String, dynamic> response =
          await accessServerRepository.postData(requestData.toMap());

      if (loadMore) {
        // Merge data cho load more (cần implement logic merge tùy theo cấu trúc response)
        var currentData = efficiencyRes.value.data;
        if (currentData != null && response['portfolios'] != null) {
          // Merge portfolios list
          List<dynamic> currentPortfolios = currentData['portfolios'] ?? [];
          List<dynamic> newPortfolios = response['portfolios'] ?? [];

          var mergedData = Map<String, dynamic>.from(currentData);
          mergedData['portfolios'] = [...currentPortfolios, ...newPortfolios];

          setEfficiencyRes(ApiResponse.completed(mergedData));

          // Check if has more data
          if (newPortfolios.length < 10) {
            _efficiencyHasMore.value = false;
          }
        }
      } else {
        setEfficiencyRes(ApiResponse.completed(response));
        if (response['portfolios'] != null &&
            (response['portfolios'] as List).length < 10) {
          _efficiencyHasMore.value = false;
        }
      }

      if (response['portfolios'] != null &&
          (response['portfolios'] as List).isNotEmpty) {
        _efficiencyPage.value = currentPage + 1;
      } else {
        _efficiencyHasMore.value = false;
      }
    } catch (e, s) {
      print('Error fetching efficiency data: $e');
      s.printError();
      if (!loadMore) {
        setEfficiencyRes(ApiResponse.error(e.toString()));
      }
    } finally {
      if (loadMore) {
        _isLoadingMoreEfficiency.value = false;
      }
    }
  }

  // Method để refresh data của tab hiện tại
  Future<void> refreshCurrentTab() async {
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

  // Load more cho efficiency
  Future<void> loadMoreEfficiency() async {
    print('Load more efficiency');
    await fetchPortfolioEfficiency(loadMore: true);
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
    final hasMore = hasMoreDataForFilter(type);
    final isLoadingMore = isLoadingMoreForFilter(type);

    // Thêm 1 item cho loading indicator nếu đang load more hoặc còn data để load
    return data.length + ((hasMore || isLoadingMore) ? 1 : 0);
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
    };
  }

  Map<String, dynamic> get currentTabDebugInfo =>
      getTabDebugInfo(currentFilter);
}
