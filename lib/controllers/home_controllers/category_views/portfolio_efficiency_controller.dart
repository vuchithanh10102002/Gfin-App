import 'package:get/get.dart';
import 'dart:convert';
import 'package:flutter/material.dart';

import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';
import '../../../services/response/api_response.dart';
import '../../../services/response/api_status.dart';

class PortfolioEfficiencyController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final RxInt _currentIndexEfficiency = 0.obs;
  final RxBool _isExpandedEfficiency = false.obs;
  final Rx<ApiResponse<Map<String, dynamic>>> efficiencyRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;
  final RxBool _isLoadingMoreEfficiency = false.obs;
  final RxInt _efficiencyPage = 1.obs;
  final RxBool _efficiencyHasMore = true.obs;
  final RxList<dynamic> _efficiencyPortfolios = <dynamic>[].obs;

  // ScrollController cho efficiency
  ScrollController? _efficiencyScrollController;

  @override
  void onInit() {
    super.onInit();
    _initScrollController();
  }

  @override
  void onClose() {
    _efficiencyScrollController?.dispose();
    super.onClose();
  }

  void _initScrollController() {
    _efficiencyScrollController = ScrollController();
    _efficiencyScrollController!.addListener(_onScroll);
  }

  void _onScroll() {
    if (_efficiencyScrollController != null &&
        _efficiencyScrollController!.position.pixels >=
            _efficiencyScrollController!.position.maxScrollExtent - 100) {
      // Load more khi scroll gần đến cuối
      if (!_isLoadingMoreEfficiency.value && _efficiencyHasMore.value) {
        loadMoreEfficiency();
      }
    }
  }

  // Getters
  int get currentIndexEfficiency => _currentIndexEfficiency.value;
  bool get isExpandedEfficiency => _isExpandedEfficiency.value;
  bool get isLoadingEfficiency =>
      efficiencyRes.value.status == Status.loading ||
          _isLoadingMoreEfficiency.value;
  bool get isLoadingMoreEfficiency => _isLoadingMoreEfficiency.value;
  bool get efficiencyHasMore => _efficiencyHasMore.value;
  List<dynamic> get efficiencyPortfolios => _efficiencyPortfolios;
  ScrollController? get efficiencyScrollController => _efficiencyScrollController;

  void setEfficiencyRes(ApiResponse<Map<String, dynamic>> res) {
    efficiencyRes.value = res;
  }

  Future<void> fetchPortfolioEfficiency({bool loadMore = false}) async {
    if (loadMore && _isLoadingMoreEfficiency.value) {
      return;
    }

    if (loadMore && !_efficiencyHasMore.value) {
      return;
    }

    // Kiểm tra nếu đã có API call đang chạy
    if (!loadMore && efficiencyRes.value.status == Status.loading) {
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
        // Merge data cho load more
        var currentData = efficiencyRes.value.data;
        if (currentData != null && response['portfolios'] != null) {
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
      _efficiencyHasMore.value = false;
    } finally {
      if (loadMore) {
        _isLoadingMoreEfficiency.value = false;
      }
    }
  }

  // Load more cho efficiency
  Future<void> loadMoreEfficiency() async {
    print('Load more efficiency - Page: ${_efficiencyPage.value}, HasMore: ${_efficiencyHasMore.value}');
    if (!_efficiencyHasMore.value || _isLoadingMoreEfficiency.value) {
      print('Load more cancelled - HasMore: ${_efficiencyHasMore.value}, IsLoading: ${_isLoadingMoreEfficiency.value}');
      return;
    }
    await fetchPortfolioEfficiency(loadMore: true);
  }

  // Method để refresh data
  Future<void> refreshEfficiencyData() async {
    print('Refreshing efficiency data');
    _efficiencyPage.value = 1;
    _efficiencyHasMore.value = true;
    await fetchPortfolioEfficiency(loadMore: false);
  }

  // Method để check xem có thể load more không
  bool canLoadMore() {
    return _efficiencyHasMore.value && !_isLoadingMoreEfficiency.value;
  }
}