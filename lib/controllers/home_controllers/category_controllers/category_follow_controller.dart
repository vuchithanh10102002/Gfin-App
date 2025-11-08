import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../app_controllers/app_data_controller.dart';

class CategoryFollowController extends GetxController {
  AppDataController appDataController = Get.find<AppDataController>();

  // Dữ liệu hiển thị chính (không thay đổi cho đến khi bấm "Xong")
  final RxList<dynamic> _pinnedItemsView = <dynamic>[].obs;

  // Dữ liệu tạm thời trong popup (thay đổi khi drag/drop)
  final RxList<dynamic> _pinnedItems = <dynamic>[].obs;
  final RxList<dynamic> _unpinnedItems = <dynamic>[].obs;
  Rx<int> currentIndex = 0.obs;

  final RxBool _isLoading = false.obs;
  final RxBool _isLoadingMore = false.obs;
  final RxInt _currentPage = 1.obs;
  final RxBool _hasMoreData = true.obs;
  final RxString _error = ''.obs;

  // Loading states cho owner data
  final RxMap<int, bool> _ownerDataLoading = <int, bool>{}.obs;
  final RxMap<int, dynamic> _ownerDataCache = <int, dynamic>{}.obs;

  // Loading states cho stocks data
  final RxMap<int, bool> _stocksDataLoading = <int, bool>{}.obs;
  final RxMap<int, List<dynamic>> _stocksDataCache = <int, List<dynamic>>{}.obs;

  final AccessServerRepository _accessServerRepository =
      AccessServerRepository();
  final ScrollController scrollController = ScrollController();

  final Rx<ApiResponse<List<dynamic>>> portfolioListRes =
      ApiResponse<List<dynamic>>.completed([]).obs;

  final Rx<ApiResponse<List<dynamic>>> portfolioFollowRes =
      ApiResponse<List<dynamic>>.completed([]).obs;

  // Getters
  List<dynamic> get pinnedItemsView =>
      _pinnedItemsView.value; // Dữ liệu hiển thị chính
  List<dynamic> get pinnedItems => _pinnedItems.value; // Dữ liệu tạm thời
  List<dynamic> get unpinnedItems => _unpinnedItems.value; // Dữ liệu tạm thời
  bool get isLoading => _isLoading.value;
  bool get isLoadingMore => _isLoadingMore.value;
  bool get hasMoreData => _hasMoreData.value;
  String get error => _error.value;
  int get currentPage => _currentPage.value;
  Map<int, bool> get ownerDataLoading => _ownerDataLoading;
  Map<int, dynamic> get ownerDataCache => _ownerDataCache;
  Map<int, bool> get stocksDataLoading => _stocksDataLoading;
  Map<int, List<dynamic>> get stocksDataCache => _stocksDataCache;

  final Rx<ApiResponse<Map<String, dynamic>>> stockStatisticRes =
      ApiResponse<Map<String, dynamic>>.completed({}).obs;

  bool _isReloading = false;

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
    setupScrollListener();
  }

  void setupScrollListener() {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        if (!isLoadingMore && hasMoreData) {
          loadMore();
        }
      }
    });
  }

  void setPortfolioListRes(ApiResponse<List<dynamic>> res) {
    portfolioListRes.value = res;
  }

  void setPortfolioFollowRes(ApiResponse<List<dynamic>> res) {
    portfolioFollowRes.value = res;
  }

  void setStockStatisticRes(ApiResponse<Map<String, dynamic>> res) {
    stockStatisticRes.value = res;
  }

  // Load dữ liệu ban đầu
  Future<void> loadInitialData() async {
    try {
      _isLoading.value = true;
      _error.value = '';
      _currentPage.value = 1;

      await _loadfollowItems();

      // Load pinned items (không phân trang)
      await _loadPinnedItems();

      // Load unpinned items (có phân trang)
      await _loadUnpinnedItems(page: 1, isInitial: true);

      // Load owner data cho tất cả pinned items
      await _loadOwnerDataForPinnedItems();

      // Load stocks data cho tất cả pinned items
      await _loadStocksDataForPinnedItems();

      await _getPortfolioHighest();
    } catch (e) {
      _error.value = 'Lỗi khi tải dữ liệu: ${e.toString()}';
    } finally {
      _isLoading.value = false;
    }
  }

  // FIXED: Refresh data sau khi follow/unfollow
  Future<void> refreshFollowData() async {
    try {
      // Reload portfolioFollowRes để có data mới nhất
      await _loadfollowItems();

      // Reload pinned items để cập nhật pinnedItemsView
      await _loadPinnedItems();

      // Load owner data và stocks data cho các item mới
      await _loadOwnerDataForPinnedItems();
      await _loadStocksDataForPinnedItems();
    } catch (e) {
      print('Error refreshing follow data: ${e.toString()}');
    }
  }

  Future<void> resetTempData() async {
    _pinnedItems.assignAll(_pinnedItemsView);
    _unpinnedItems.clear();

    // Load lại unpinned items để có data cho popup
    await _loadUnpinnedItems(page: 1, isInitial: true);
  }

  Future<void> preparePopupData() async {
    if (_pinnedItems.isEmpty ||
        _pinnedItems.length != _pinnedItemsView.length) {
      _pinnedItems.assignAll(_pinnedItemsView);
    }

    if (_unpinnedItems.isEmpty) {
      await _loadUnpinnedItems(page: 1, isInitial: true);
    }
  }

  // Load owner data cho tất cả pinned items
  Future<void> _loadOwnerDataForPinnedItems() async {
    for (var item in _pinnedItemsView) {
      if (item['owner_id'] != null) {
        await handleGetUserPortFolio(item['owner_id']);
      }
    }
  }

  // Load stocks data cho tất cả pinned items
  Future<void> _loadStocksDataForPinnedItems() async {
    for (var item in _pinnedItemsView) {
      if (item['id'] != null) {
        await handleGetPortfolioStocks(item['id']);
      }
    }
  }

  // Load owner data cho 1 item cụ thể
  Future<void> handleGetUserPortFolio(int ownerId) async {
    // Kiểm tra xem đã load rồi hay chưa
    if (_ownerDataCache.containsKey(ownerId)) {
      return;
    }

    // Kiểm tra xem có đang load không
    if (_ownerDataLoading[ownerId] == true) {
      return;
    }

    try {
      _ownerDataLoading[ownerId] = true;

      Map<String, dynamic> data = {
        'user_id': ownerId,
      };

      RequestData requestData = RequestData(
        query: 'user_detail',
        data: jsonEncode(data),
      );

      final response =
          await _accessServerRepository.postData(requestData.toMap());

      // Parse response
      dynamic ownerData = _parseOwnerDataResponse(response);

      // Cache owner data
      _ownerDataCache[ownerId] = ownerData;

      // Update pinned items view với owner_data
      _updatePinnedItemsViewWithOwnerData(ownerId, ownerData);
    } catch (e) {
      print('Error loading owner data for ID $ownerId: ${e.toString()}');
      _ownerDataCache[ownerId] = null; // Cache null để không load lại
    } finally {
      _ownerDataLoading[ownerId] = false;
    }
  }

  // Load stocks data cho 1 portfolio cụ thể
  Future<void> handleGetPortfolioStocks(int portfolioId) async {
    // Kiểm tra xem đã load rồi hay chưa
    if (_stocksDataCache.containsKey(portfolioId)) {
      return;
    }

    // Kiểm tra xem có đang load không
    if (_stocksDataLoading[portfolioId] == true) {
      return;
    }

    try {
      _stocksDataLoading[portfolioId] = true;

      Map<String, dynamic> data = {
        'portfolio_id': portfolioId,
      };

      RequestData requestData = RequestData(
        query: 'portfolio_stock_list',
        data: jsonEncode(data),
      );

      final response =
          await _accessServerRepository.postData(requestData.toMap());
      // Parse response
      List<dynamic> stocksData = _parseStocksDataResponse(response);

      // Cache stocks data
      _stocksDataCache[portfolioId] = stocksData;

      // Update pinned items view với stocks_data
      _updatePinnedItemsViewWithStocksData(portfolioId, stocksData);
    } catch (e) {
      print(
          'Error loading stocks data for portfolio ID $portfolioId: ${e.toString()}');
      _stocksDataCache[portfolioId] = []; // Cache empty list để không load lại
    } finally {
      _stocksDataLoading[portfolioId] = false;
    }
  }

  Future<void> _getPortfolioHighest() async {
    setPortfolioListRes(ApiResponse.loading());
    try {
      RequestData requestData = RequestData(
        query: 'portfolio_list',
        data: jsonEncode({'page': 1, 'owner_id': '', 'type': 'highest'}),
      );

      final List<dynamic> portfolios =
          await _accessServerRepository.postData(requestData.toMap());

      setPortfolioListRes(ApiResponse.completed(portfolios));
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> addPortfolioToUnpinned(int portfolioId) async {
    try {
      // Kiểm tra xem portfolio đã tồn tại trong portfolioFollowRes chưa
      if (portfolioFollowRes.value.data != null) {
        bool existsInFollow = portfolioFollowRes.value.data!
            .any((item) => item['id'] == portfolioId);
        if (existsInFollow) {
          print('Portfolio với ID $portfolioId đã tồn tại trong follow list');
          return;
        }
      }

      // Gọi API để lấy thông tin portfolio
      Map<String, dynamic> data = {
        'portfolio_id': portfolioId,
      };

      RequestData requestData = RequestData(
        query: 'portfolio_detail',
        data: jsonEncode(data),
      );

      final response =
          await _accessServerRepository.postData(requestData.toMap());

      // Update appDataController
      appDataController.appDataRes.value.data!.followingPortfolio
          .add(portfolioId);
      appDataController.appDataRes.refresh();

      // Parse portfolio data
      dynamic portfolioData = _parsePortfolioResponse(response);

      if (portfolioData == null) {
        throw Exception('Không tìm thấy portfolio với ID $portfolioId');
      }

      if (portfolioFollowRes.value.data == null) {
        setPortfolioFollowRes(ApiResponse.completed([portfolioData]));
      } else {
        List<dynamic> updatedData = List.from(portfolioFollowRes.value.data!);
        updatedData.insert(0, portfolioData);
        setPortfolioFollowRes(ApiResponse.completed(updatedData));
      }

      _unpinnedItems.insert(0, portfolioData);

      // Load owner data nếu có owner_id
      if (portfolioData['owner_id'] != null) {
        await handleGetUserPortFolio(portfolioData['owner_id']);

        _updatePortfolioFollowResWithOwnerDataById(
            portfolioId, _ownerDataCache[portfolioData['owner_id']]);
      }

      // Load stocks data
      await handleGetPortfolioStocks(portfolioId);
    } catch (e) {
      print('Error adding portfolio to unpinned: ${e.toString()}');
      Get.snackbar(
        'Lỗi',
        'Không thể thêm portfolio: ${e.toString()}',
        backgroundColor: Colors.red.shade100,
      );
    }
  }

  dynamic _parsePortfolioResponse(dynamic response) {
    if (response is Map<String, dynamic>) {
      return response['data'] ?? response;
    }
    return response;
  }

  // Parse owner data response
  dynamic _parseOwnerDataResponse(dynamic response) {
    if (response is Map<String, dynamic>) {
      return response['data'] ?? response;
    }
    return response;
  }

  // Parse stocks data response
  List<dynamic> _parseStocksDataResponse(dynamic response) {
    if (response is List) {
      return response;
    } else if (response is Map<String, dynamic>) {
      return response['data'] ?? [];
    }
    return [];
  }

  void _updatePinnedItemsViewWithOwnerData(int ownerId, dynamic ownerData) {
    // Update pinnedItemsView
    for (int i = 0; i < _pinnedItemsView.length; i++) {
      if (_pinnedItemsView[i]['owner_id'] == ownerId) {
        Map<String, dynamic> updatedItem =
            Map<String, dynamic>.from(_pinnedItemsView[i]);
        updatedItem['owner_data'] = ownerData;
        _pinnedItemsView[i] = updatedItem;
      }
    }

    // Update temp data nếu có
    for (int i = 0; i < _pinnedItems.length; i++) {
      if (_pinnedItems[i]['owner_id'] == ownerId) {
        Map<String, dynamic> updatedItem =
            Map<String, dynamic>.from(_pinnedItems[i]);
        updatedItem['owner_data'] = ownerData;
        _pinnedItems[i] = updatedItem;
      }
    }

    // Update unpinned items
    for (int i = 0; i < _unpinnedItems.length; i++) {
      if (_unpinnedItems[i]['owner_id'] == ownerId) {
        Map<String, dynamic> updatedItem =
            Map<String, dynamic>.from(_unpinnedItems[i]);
        updatedItem['owner_data'] = ownerData;
        _unpinnedItems[i] = updatedItem;
      }
    }

    // Update portfolioFollowRes với owner data
    _updatePortfolioFollowResWithOwnerData(ownerId, ownerData);
  }

  void _updatePinnedItemsViewWithStocksData(
      int portfolioId, List<dynamic> stocksData) {
    // Update pinnedItemsView
    for (int i = 0; i < _pinnedItemsView.length; i++) {
      if (_pinnedItemsView[i]['id'] == portfolioId) {
        Map<String, dynamic> updatedItem =
            Map<String, dynamic>.from(_pinnedItemsView[i]);
        updatedItem['stocks'] = stocksData;
        _pinnedItemsView[i] = updatedItem;
      }
    }

    // Update temp data nếu có
    for (int i = 0; i < _pinnedItems.length; i++) {
      if (_pinnedItems[i]['id'] == portfolioId) {
        Map<String, dynamic> updatedItem =
            Map<String, dynamic>.from(_pinnedItems[i]);
        updatedItem['stocks'] = stocksData;
        _pinnedItems[i] = updatedItem;
      }
    }

    // Update unpinned items
    for (int i = 0; i < _unpinnedItems.length; i++) {
      if (_unpinnedItems[i]['id'] == portfolioId) {
        Map<String, dynamic> updatedItem =
            Map<String, dynamic>.from(_unpinnedItems[i]);
        updatedItem['stocks'] = stocksData;
        _unpinnedItems[i] = updatedItem;
      }
    }

    // Update portfolioFollowRes với stocks data
    _updatePortfolioFollowResWithStocksData(portfolioId, stocksData);
  }

  void _updatePortfolioFollowResWithOwnerData(int ownerId, dynamic ownerData) {
    if (portfolioFollowRes.value.data != null) {
      List<dynamic> updatedData = List.from(portfolioFollowRes.value.data!);
      bool hasUpdate = false;

      for (int i = 0; i < updatedData.length; i++) {
        if (updatedData[i]['owner_id'] == ownerId) {
          Map<String, dynamic> updatedItem =
              Map<String, dynamic>.from(updatedData[i]);
          updatedItem['owner_data'] = ownerData;
          updatedData[i] = updatedItem;
          hasUpdate = true;
        }
      }

      if (hasUpdate) {
        setPortfolioFollowRes(ApiResponse.completed(updatedData));
      }
    }
  }

  void _updatePortfolioFollowResWithOwnerDataById(
      int portfolioId, dynamic ownerData) {
    if (portfolioFollowRes.value.data != null) {
      List<dynamic> updatedData = List.from(portfolioFollowRes.value.data!);
      bool hasUpdate = false;

      for (int i = 0; i < updatedData.length; i++) {
        if (updatedData[i]['id'] == portfolioId) {
          Map<String, dynamic> updatedItem =
              Map<String, dynamic>.from(updatedData[i]);
          updatedItem['owner_data'] = ownerData;
          updatedData[i] = updatedItem;
          hasUpdate = true;
          break;
        }
      }

      if (hasUpdate) {
        setPortfolioFollowRes(ApiResponse.completed(updatedData));
      }
    }
  }

  void _updatePortfolioFollowResWithStocksData(
      int portfolioId, List<dynamic> stocksData) {
    if (portfolioFollowRes.value.data != null) {
      List<dynamic> updatedData = List.from(portfolioFollowRes.value.data!);
      bool hasUpdate = false;

      for (int i = 0; i < updatedData.length; i++) {
        if (updatedData[i]['id'] == portfolioId) {
          Map<String, dynamic> updatedItem =
              Map<String, dynamic>.from(updatedData[i]);
          updatedItem['stocks'] = stocksData;
          updatedData[i] = updatedItem;
          hasUpdate = true;
          break;
        }
      }

      if (hasUpdate) {
        setPortfolioFollowRes(ApiResponse.completed(updatedData));
      }
    }
  }

  // Get owner data cho 1 item (helper method)
  dynamic getOwnerDataForItem(dynamic item) {
    int? ownerId = item['owner_id'];
    if (ownerId != null && _ownerDataCache.containsKey(ownerId)) {
      return _ownerDataCache[ownerId];
    }
    return item['owner_data']; // Fallback to existing data if any
  }

  // Get stocks data cho 1 item (helper method)
  List<dynamic> getStocksDataForItem(dynamic item) {
    int? portfolioId = item['id'];
    if (portfolioId != null && _stocksDataCache.containsKey(portfolioId)) {
      return _stocksDataCache[portfolioId] ?? [];
    }
    return item['stocks'] ?? []; // Fallback to existing data if any
  }

  // Check if owner data is loading
  bool isOwnerDataLoading(int ownerId) {
    return _ownerDataLoading[ownerId] == true;
  }

  // Check if stocks data is loading
  bool isStocksDataLoading(int portfolioId) {
    return _stocksDataLoading[portfolioId] == true;
  }

  // Load more data (chỉ cho unpinned items)
  Future<void> loadMore() async {
    if (!hasMoreData || isLoadingMore) return;

    try {
      _isLoadingMore.value = true;
      int nextPage = _currentPage.value + 1;

      await _loadUnpinnedItems(page: nextPage, isInitial: false);
      _currentPage.value = nextPage;
    } catch (e) {
      Get.snackbar(
        'Lỗi',
        'Không thể tải thêm dữ liệu: ${e.toString()}',
        backgroundColor: Colors.red.shade100,
      );
    } finally {
      _isLoadingMore.value = false;
    }
  }

  // Load pinned items (1 lần duy nhất, không phân trang)
  Future<void> _loadPinnedItems() async {
    Map<String, dynamic> data = {
      'page': 1,
      'type': 'pinned',
    };

    RequestData requestData = RequestData(
      query: 'following_portfolio_list',
      data: jsonEncode(data),
    );

    final response =
        await _accessServerRepository.postData(requestData.toMap());

    List<dynamic> pinnedPortfolios = _parseApiResponse(response);

    // Chỉ update pinnedItemsView khi load data từ server
    _pinnedItemsView.assignAll(pinnedPortfolios);
  }

  Future<void> _loadfollowItems() async {
    Map<String, dynamic> data = {
      'page': 1,
      'type': '',
    };

    RequestData requestData = RequestData(
      query: 'following_portfolio_list',
      data: jsonEncode(data),
    );

    setPortfolioFollowRes(ApiResponse.loading());
    try {
      final response =
          await _accessServerRepository.postData(requestData.toMap());

      setPortfolioFollowRes(ApiResponse.completed(response));
    } catch (e) {
      print(e.toString());
      setPortfolioFollowRes(ApiResponse.completed(null));
    }
  }

  // Load unpinned items (có phân trang)
  Future<void> _loadUnpinnedItems({
    required int page,
    required bool isInitial,
  }) async {
    Map<String, dynamic> data = {
      'page': page,
      'type': 'unpinned',
    };

    RequestData requestData = RequestData(
      query: 'following_portfolio_list',
      data: jsonEncode(data),
    );

    final response =
        await _accessServerRepository.postData(requestData.toMap());
    List<dynamic> unpinnedPortfolios = _parseApiResponse(response);

    if (isInitial) {
      _unpinnedItems.assignAll(unpinnedPortfolios);
    } else {
      _unpinnedItems.addAll(unpinnedPortfolios);
    }

    // Check if has more data
    const int expectedItemsPerPage = 10;
    if (unpinnedPortfolios.length < expectedItemsPerPage) {
      _hasMoreData.value = false;
    }
  }

  List<dynamic> _parseApiResponse(dynamic response) {
    if (response is List) {
      return response;
    } else if (response is Map<String, dynamic>) {
      return response['data'] ?? [];
    }
    return [];
  }

  // Reorder pinned items (chỉ thay đổi temp data)
  void reorderPinnedItems(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final item = _pinnedItems.removeAt(oldIndex);
    _pinnedItems.insert(newIndex, item);
  }

  Future<void> togglePin(dynamic item) async {
    if (_pinnedItems.contains(item)) {
      _pinnedItems.remove(item);
      _unpinnedItems.insert(0, item);
    } else {
      _unpinnedItems.remove(item);
      _pinnedItems.add(item);

      int? portfolioId = item['id'];
      int? ownerId = item['owner_id'];

      // Load owner data cho item mới được pin nếu chưa có
      if (ownerId != null && !_ownerDataCache.containsKey(ownerId)) {
        await handleGetUserPortFolio(ownerId);
      }

      // Load stocks data cho item mới được pin nếu chưa có
      if (portfolioId != null && !_stocksDataCache.containsKey(portfolioId)) {
        await handleGetPortfolioStocks(portfolioId);
      }

      // Nếu đã có cache, update ngay lập tức
      if (ownerId != null && _ownerDataCache.containsKey(ownerId)) {
        // Update item trong _pinnedItems với owner data từ cache
        for (int i = 0; i < _pinnedItems.length; i++) {
          if (_pinnedItems[i]['id'] == portfolioId) {
            Map<String, dynamic> updatedItem =
                Map<String, dynamic>.from(_pinnedItems[i]);
            updatedItem['owner_data'] = _ownerDataCache[ownerId];
            _pinnedItems[i] = updatedItem;
            break;
          }
        }
      }

      if (portfolioId != null && _stocksDataCache.containsKey(portfolioId)) {
        // Update item trong _pinnedItems với stocks data từ cache
        for (int i = 0; i < _pinnedItems.length; i++) {
          if (_pinnedItems[i]['id'] == portfolioId) {
            Map<String, dynamic> updatedItem =
                Map<String, dynamic>.from(_pinnedItems[i]);
            updatedItem['stocks'] = _stocksDataCache[portfolioId];
            _pinnedItems[i] = updatedItem;
            break;
          }
        }
      }
    }
  }

  Future<void> applyChanges() async {
    try {
      // Đảm bảo tất cả pinned items có đầy đủ owner data và stocks data
      for (var item in _pinnedItems) {
        int? portfolioId = item['id'];
        int? ownerId = item['owner_id'];

        // Load owner data nếu chưa có
        if (ownerId != null && !_ownerDataCache.containsKey(ownerId)) {
          await handleGetUserPortFolio(ownerId);
        }

        // Load stocks data nếu chưa có
        if (portfolioId != null && !_stocksDataCache.containsKey(portfolioId)) {
          await handleGetPortfolioStocks(portfolioId);
        }
      }

      // Update view data với temp data (bao gồm cả data mới load)
      List<dynamic> updatedPinnedItems = [];
      for (var item in _pinnedItems) {
        Map<String, dynamic> updatedItem = Map<String, dynamic>.from(item);

        int? portfolioId = item['id'];
        int? ownerId = item['owner_id'];

        // Merge owner data từ cache
        if (ownerId != null && _ownerDataCache.containsKey(ownerId)) {
          updatedItem['owner_data'] = _ownerDataCache[ownerId];
        }

        // Merge stocks data từ cache
        if (portfolioId != null && _stocksDataCache.containsKey(portfolioId)) {
          updatedItem['stocks'] = _stocksDataCache[portfolioId];
        }

        updatedPinnedItems.add(updatedItem);
      }

      _pinnedItemsView.assignAll(updatedPinnedItems);

      // Call API to save changes
      List<int> idListPinnedItems =
          _pinnedItems.map((item) => item['id'] as int).toList();

      RequestData requestData = RequestData(
          query: 'update_following_pos',
          data: jsonEncode({'portfolio_ids': idListPinnedItems}));

      currentIndex.value = 0;

      final response =
          await _accessServerRepository.postData(requestData.toMap());

      Get.snackbar(
        'Thành công',
        'Đã lưu thay đổi!',
        backgroundColor: Colors.green.shade100,
      );
    } catch (e) {
      print(e.toString());
      Get.snackbar(
        'Lỗi',
        'Không thể lưu: ${e.toString()}',
        backgroundColor: Colors.red.shade100,
      );

      // Revert changes nếu có lỗi
      await resetTempData();
    }
  }

  @Deprecated('Use applyChanges() instead')
  Future<void> saveChanges() async {
    await applyChanges();
  }

  void cancelChanges() {
    resetTempData();
  }

  // Refresh owner data (nếu cần)
  Future<void> refreshOwnerData(int ownerId) async {
    _ownerDataCache.remove(ownerId);
    await handleGetUserPortFolio(ownerId);
  }

  // Clear owner data cache
  void clearOwnerDataCache() {
    _ownerDataCache.clear();
    _ownerDataLoading.clear();
  }

  Future<void> _fetchSendQuickOrder(RequestData req) async {
    try {
      final data = await _accessServerRepository.postData(req.toMap());
      print(data);
    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> handleSendQuickOrder(int id) async {
    RequestData requestData = RequestData(
        query: 'send_quick_order', data: jsonEncode({'portfolio_id': id}));

    await _fetchSendQuickOrder(requestData);
  }

  Future<void> _fetchGetStockStatistic(RequestData req) async {
    setStockStatisticRes(ApiResponse.loading());
    try {
      final data = await _accessServerRepository.postData(req.toMap());
      setStockStatisticRes(ApiResponse.completed(data));
    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> handleGetStockStatistic(int id) async {
    RequestData requestData = RequestData(
        query: 'stock_statistic', data: jsonEncode({'stock_id': id}));

    await _fetchGetStockStatistic(requestData);
  }

  Future<void> reloadAllData() async {
    if (_isReloading) return;

    try {
      _isReloading = true;
      _isLoading.value = true;
      _error.value = '';

      // Reset trạng thái
      _currentPage.value = 1;
      _hasMoreData.value = true;

      // Clear cache
      _ownerDataCache.clear();
      _ownerDataLoading.clear();
      _stocksDataCache.clear();
      _stocksDataLoading.clear();

      // Clear data cũ
      _pinnedItemsView.clear();
      _pinnedItems.clear();
      _unpinnedItems.clear();

      await Future.delayed(Duration(milliseconds: 50));

      // Load lại toàn bộ
      await _loadfollowItems();              // follow data
      await _loadPinnedItems();              // pinned
      await _loadUnpinnedItems(page: 1, isInitial: true); // unpinned
      await _loadOwnerDataForPinnedItems();  // owner data
      await _loadStocksDataForPinnedItems(); // stocks data
      await _getPortfolioHighest();          // portfolio highest
    } catch (e) {
      print(e.toString());
      _error.value = 'Lỗi khi reload dữ liệu: ${e.toString()}';
      Get.snackbar(
        'Lỗi',
        _error.value,
        backgroundColor: Colors.red.shade100,
      );
    } finally {
      _isLoading.value = false;
      _isReloading = false;
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
