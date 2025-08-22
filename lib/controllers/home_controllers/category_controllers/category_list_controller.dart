import 'dart:convert';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gfin/models/portfolio/portfolio.dart';
import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../services/response/api_status.dart';

class CategoryListController extends GetxController {
  // Reactive state variables
  final RxInt _currentIndex = 0.obs;
  final RxBool _isExpanded = false.obs;
  final RxString _error = ''.obs;

  // API response state
  final Rx<ApiResponse<List<dynamic>>> portfolioListRes =
      ApiResponse<List<dynamic>>.completed([]).obs;

  // Dữ liệu cho từng tab
  Map<int, RxList<dynamic>> _tabData = {
    0: <dynamic>[].obs, // Thịnh hành
    1: <dynamic>[].obs, // Mới nhất
    // 2: <dynamic>[].obs, // AI gợi ý
    2: <dynamic>[].obs, // Tất cả
  };

  // Track page hiện tại của từng tab
  final Map<int, RxInt> _currentPage = {
    0: 1.obs,
    1: 1.obs,
    // 2: 1.obs,
    2: 1.obs,
  };

  // Track có thể load more không
  final Map<int, RxBool> _hasMoreData = {
    0: true.obs,
    1: true.obs,
    // 2: true.obs,
    2: true.obs,
  };

  // Track đã load dữ liệu chưa
  final Map<int, RxBool> _dataLoaded = {
    0: false.obs,
    1: false.obs,
    // 2: false.obs,
    2: false.obs,
  };

  // Loading state riêng cho load more
  final RxBool _isLoadingMore = false.obs;

  // Repository
  final AccessServerRepository _accessServerRepository = AccessServerRepository();

  // User ID for filtering (if needed)
  final RxString _userId = ''.obs;

  // Tab configuration with API parameters
  final List<Map<String, dynamic>> tabItems = [
    {
      'title': 'Thịnh hành',
      'type': 'highest',
      'owner_id': '',
    },
    {
      'title': 'Mới nhất',
      'type': 'newest',
      'owner_id': '',
    },
    // {
    //   'title': 'AI gợi ý',
    //   'icon': 'assets/icons/ai-icon.svg',
    //   'filter': '',
    //   'owner_id': '',
    //   'disabled': true, // Tạm thời disable
    // },
    {
      'title': 'Tất cả',
      'type': '',
      'owner_id': '',
    },
  ];

  // Getters
  int get currentIndex => _currentIndex.value;
  bool get isExpanded => _isExpanded.value;
  bool get isLoading => portfolioListRes.value.status == Status.loading || _isLoadingMore.value;
  bool get isLoadingMore => _isLoadingMore.value;
  String get error => _error.value;
  String get userId => _userId.value;

  List<dynamic> get currentTabData => _tabData[currentIndex]?.value ?? [];

  int get itemCount => isExpanded ?
  currentTabData.length :
  (currentTabData.length > 6 ? 6 : currentTabData.length);

  bool get canShowMore => currentTabData.length > 6;
  bool get hasData => currentTabData.isNotEmpty;
  bool get isCurrentTabLoaded => _dataLoaded[currentIndex]?.value ?? false;
  bool get isCurrentTabDisabled => tabItems[currentIndex]['disabled'] == true;
  bool get hasMoreData => _hasMoreData[currentIndex]?.value ?? false;
  int get currentPage => _currentPage[currentIndex]?.value ?? 1;

  @override
  void onInit() {
    super.onInit();
    // Load tab đầu tiên
    loadTabData(0);
  }

  @override
  void onReady() {
    super.onReady();
    if (!isCurrentTabLoaded) {
      loadTabData(currentIndex);
    }
  }

  // Set user ID for filtering user's portfolios
  void setUserId(String? userId) {
    _userId.value = userId ?? '';
    // Clear all data when user changes
    _tabData.forEach((key, value) => value.clear());
    _dataLoaded.forEach((key, value) => value.value = false);
    _currentPage.forEach((key, value) => value.value = 1);
    _hasMoreData.forEach((key, value) => value.value = true);
  }

  // Change current tab
  void changeTab(int index) {
    if (_currentIndex.value != index) {
      _currentIndex.value = index;
      _isExpanded.value = false;
      _error.value = '';

      // Skip AI tab for now
      if (isCurrentTabDisabled) {
        _setError('Tính năng AI gợi ý đang được phát triển');
        return;
      }

      if (!(_dataLoaded[index]?.value ?? false)) {
        loadTabData(index);
      }
    }
  }

  // Toggle expand/collapse
  void toggleExpanded() {
    _isExpanded.value = !_isExpanded.value;
  }

  // Build API parameters for specific tab
  Map<String, dynamic> _buildApiParams(int tabIndex, {int page = 1}) {
    final tabConfig = tabItems[tabIndex];

    Map<String, dynamic> data = {
      'page': page,
    };

    // Add owner_id if filtering by user
    String ownerId = tabConfig['owner_id'] ?? '';
    data['owner_id'] = ownerId;

    // Add filter parameter
    String filter = tabConfig['filter'] ?? '';
    if (filter.isNotEmpty) {
      data['filter'] = filter;
    }

    return data;
  }

  // Set portfolio list response
  void setPortfolioListRes(ApiResponse<List<dynamic>> res) {
    portfolioListRes.value = res;
  }

  // Load data for specific tab
  Future<void> loadTabData(int tabIndex, {bool forceRefresh = false, int page = 1}) async {
    if (!forceRefresh && (_dataLoaded[tabIndex]?.value ?? false) && page == 1) return;

    // Skip disabled tabs
    if (tabItems[tabIndex]['disabled'] == true) {
      _setError('Tính năng này đang được phát triển');
      return;
    }

    // Set loading state
    if (page == 1) {
      setPortfolioListRes(ApiResponse.loading());
    } else {
      _isLoadingMore.value = true;
    }

    _error.value = '';

    try {
      final data = _buildApiParams(tabIndex, page: page);

      RequestData requestData = RequestData(
        query: 'portfolio_list',
        data: jsonEncode(data),
      );

      final List<dynamic> response = await _accessServerRepository.postData(requestData.toMap());

      List<dynamic> portfolios = _parseApiResponse(response);

      if (page == 1) {
        // First page - replace data
        _tabData[tabIndex]?.assignAll(portfolios);
        _currentPage[tabIndex]?.value = 1;
      } else {
        // Additional pages - append data
        _tabData[tabIndex]?.addAll(portfolios);
        _currentPage[tabIndex]?.value = page;
      }

      // Check if there's more data (nếu trả về ít hơn expected thì không còn data)
      const int expectedItemsPerPage = 10; // Điều chỉnh theo API của bạn
      if (portfolios.length < expectedItemsPerPage) {
        _hasMoreData[tabIndex]?.value = false;
      }

      _dataLoaded[tabIndex]?.value = true;

      if (page == 1) {
        setPortfolioListRes(ApiResponse.completed(portfolios));
      }

    } catch (e) {
      print('Error loading tab data: $e'); // Debug log
      String errorMessage = 'Có lỗi xảy ra khi tải dữ liệu: ${e.toString()}';
      _setError(errorMessage);

      if (page == 1) {
        setPortfolioListRes(ApiResponse.error(errorMessage));
      }

      Get.snackbar(
        'Lỗi',
        errorMessage,
        icon: const Icon(Icons.error, color: Colors.red),
        colorText: Colors.white,
        backgroundColor: const Color(0xFF312E2E),
        duration: const Duration(seconds: 3),
      );
    } finally {
      _isLoadingMore.value = false;
    }
  }

  // Load more data (pagination)
  Future<void> loadMore() async {
    // Kiểm tra điều kiện load more
    if (isLoading || !hasMoreData || !isExpanded) return;

    int nextPage = currentPage + 1;
    await loadTabData(currentIndex, page: nextPage);
  }

  // Refresh current tab
  Future<void> refreshCurrentTab() async {
    _dataLoaded[currentIndex]?.value = false;
    _currentPage[currentIndex]?.value = 1;
    _hasMoreData[currentIndex]?.value = true;
    await loadTabData(currentIndex, forceRefresh: true);
  }

  // Load user's portfolios (for profile page)
  Future<void> loadUserPortfolios(String userId, {int page = 1}) async {
    setPortfolioListRes(ApiResponse.loading());
    _error.value = '';

    try {
      Map<String, dynamic> data = {
        'page': page,
        'owner_id': userId,
      };

      RequestData requestData = RequestData(
        query: 'portfolio_list',
        data: jsonEncode(data),
      );

      final dynamic response = await _accessServerRepository.postData(requestData.toMap());
      List<dynamic> userPortfolios = _parseApiResponse(response);

      // Store in current tab
      _tabData[currentIndex]?.value = userPortfolios;
      setPortfolioListRes(ApiResponse.completed(userPortfolios));

    } catch (e) {
      String errorMessage = 'Không thể tải danh mục của người dùng: ${e.toString()}';
      _setError(errorMessage);
      setPortfolioListRes(ApiResponse.error(errorMessage));
    }
  }

  // Parse API response
  List<dynamic> _parseApiResponse(dynamic response) {
    // Handle different response types
    if (response is List) {
      // If API returns array directly
      return response;
    } else if (response is Map<String, dynamic>) {
      // If API returns object with data field
      return response['data'] ?? [];
    }
    return [];
  }

  void _setError(String error) {
    _error.value = error;
  }

  // Clear error
  void clearError() {
    _error.value = '';
  }

  // Get data for specific index in current tab
  dynamic getItemData(int index) {
    if (index < currentTabData.length) {
      return currentTabData[index];
    }
    return null;
  }

  // Search portfolios with specific filter
  Future<void> searchPortfolios({
    String? query,
    String? filter,
    String? ownerId,
    int page = 1
  }) async {
    setPortfolioListRes(ApiResponse.loading());
    _error.value = '';

    try {
      Map<String, dynamic> data = {
        'page': page,
      };

      if (ownerId != null && ownerId.isNotEmpty) {
        data['owner_id'] = ownerId;
      }

      if (filter != null && filter.isNotEmpty) {
        data['type'] = filter;
      }

      // Add search query if your API supports it
      if (query != null && query.isNotEmpty) {
        data['search'] = query;
      }

      RequestData requestData = RequestData(
        query: 'portfolio_list',
        data: jsonEncode(data),
      );

      final dynamic response = await _accessServerRepository.postData(requestData.toMap());
      List<dynamic> searchResults = _parseApiResponse(response);

      _tabData[currentIndex]?.value = searchResults;
      setPortfolioListRes(ApiResponse.completed(searchResults));

    } catch (e) {
      String errorMessage = 'Không thể tìm kiếm: ${e.toString()}';
      _setError(errorMessage);
      setPortfolioListRes(ApiResponse.error(errorMessage));
    }
  }

  // Get tab name for debugging
  String getCurrentTabName() {
    return tabItems[currentIndex]['title'] ?? 'Unknown';
  }

  // Check if tab has filter
  bool hasFilter(int tabIndex) {
    return (tabItems[tabIndex]['type'] ?? '').isNotEmpty;
  }

  // update field
  void updateItemField(int itemId, String fieldName, dynamic newValue) {
    // Duyệt qua tất cả các tab để tìm và update
    _tabData.forEach((tabIndex, tabData) {
      for (int i = 0; i < tabData.length; i++) {
        var item = tabData[i];
        if (item is Map<String, dynamic> && item['id'] == itemId) {
          // Tạo bản copy của item để trigger reactivity
          Map<String, dynamic> updatedItem = Map<String, dynamic>.from(item);
          updatedItem[fieldName] = newValue;

          // Update item trong list
          tabData[i] = updatedItem;

          // Nếu đang ở tab hiện tại thì update portfolioListRes
          if (tabIndex == currentIndex) {
            setPortfolioListRes(ApiResponse.completed(tabData.toList()));
          }
        }
      }
    });
  }

  void decrementTotalFollowers(int itemId) {
    decrementItemField(itemId, 'total_followers', decreaseBy: 1);
  }

  void decrementItemField(int itemId, String fieldName, {int decreaseBy = 1}) {
    _tabData.forEach((tabIndex, tabData) {
      for (int i = 0; i < tabData.length; i++) {
        var item = tabData[i];
        if (item is Map<String, dynamic> && item['id'] == itemId) {
          // Tạo bản copy của item
          Map<String, dynamic> updatedItem = Map<String, dynamic>.from(item);

          // Lấy giá trị hiện tại
          dynamic currentValue = updatedItem[fieldName];

          // Kiểm tra và giảm giá trị
          if (currentValue is int) {
            updatedItem[fieldName] = currentValue - decreaseBy;
          } else if (currentValue is double) {
            updatedItem[fieldName] = currentValue - decreaseBy;
          } else if (currentValue is String) {
            // Thử convert string sang số
            int? numValue = int.tryParse(currentValue);
            if (numValue != null) {
              updatedItem[fieldName] = (numValue - decreaseBy).toString();
            }
          }

          // Update item trong list
          tabData[i] = updatedItem;

          // Update portfolioListRes nếu đang ở tab hiện tại
          if (tabIndex == currentIndex) {
            setPortfolioListRes(ApiResponse.completed(tabData.toList()));
          }
        }
      }
    });
  }

  void ensureCurrentTabHasData() {
    if (!isCurrentTabLoaded && !isLoading) {
      loadTabData(currentIndex);
    }
  }

  Future<void> reloadAllData() async {
    _tabData.forEach((key, value) => value.clear());
    _dataLoaded.forEach((key, value) => value.value = false);
    _currentPage.forEach((key, value) => value.value = 1);
    _hasMoreData.forEach((key, value) => value.value = true);

    _error.value = '';
    _isLoadingMore.value = false;

    await loadTabData(currentIndex, forceRefresh: true);
  }

  // @override
  // void onClose() {
  //   // Clean up resources
  //   _tabData.clear();
  //   _dataLoaded.clear();
  //   _currentPage.clear();
  //   _hasMoreData.clear();
  //   super.onClose();
  // }
}