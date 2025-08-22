import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';

import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class NotifyController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final Rx<ApiResponse<List<dynamic>>> notifyListRes =
      ApiResponse<List<dynamic>>.completed([]).obs;

  // Biến để quản lý phân trang
  RxInt currentPage = 1.obs;
  RxBool hasMoreData = true.obs;
  RxBool isLoadingMore = false.obs;
  RxBool isFirstLoad = true.obs;

  // Số item mỗi trang (có thể điều chỉnh theo API)
  final int itemsPerPage = 10;

  void setNotifyListRes(ApiResponse<List<dynamic>> res) {
    notifyListRes.value = res;
  }

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  void initData() async {
    currentPage.value = 1;
    hasMoreData.value = true;
    isFirstLoad.value = true;
    await _fetchNotifyList(page: 1, isRefresh: true);
  }

  // Refresh data (pull to refresh)
  Future<void> refreshData() async {
    currentPage.value = 1;
    hasMoreData.value = true;
    await _fetchNotifyList(page: 1, isRefresh: true);
  }

  // Load more data
  Future<void> loadMoreData() async {
    if (!hasMoreData.value || isLoadingMore.value) return;

    currentPage.value++;
    await _fetchNotifyList(page: currentPage.value, isRefresh: false);
  }

  Future<void> _fetchNotifyList({int page = 1, bool isRefresh = false}) async {
    RequestData requestData = RequestData(
        query: 'notification_list',
        data: jsonEncode({'page': page})
    );

    if (isRefresh) {
      isFirstLoad.value = true;
      setNotifyListRes(ApiResponse.loading());
    } else {
      isLoadingMore.value = true;
    }

    try {
      final data = await accessServerRepository.postData(requestData.toMap());

      List<dynamic> newItems = data is List ? data : [];

      if (isRefresh) {
        // Refresh: thay thế toàn bộ danh sách
        setNotifyListRes(ApiResponse.completed(newItems));
        isFirstLoad.value = false;
      } else {
        // Load more: thêm vào danh sách hiện tại
        List<dynamic> currentItems = notifyListRes.value.data ?? [];
        List<dynamic> allItems = [...currentItems, ...newItems];
        setNotifyListRes(ApiResponse.completed(allItems));
      }

      // Kiểm tra còn data để load không
      hasMoreData.value = newItems.length >= itemsPerPage;

    } catch(e, s) {
      s.printError();
      if (isRefresh) {
        setNotifyListRes(ApiResponse.error(e.toString()));
        isFirstLoad.value = false;
      } else {
        currentPage.value--; // Rollback page nếu lỗi
      }
    } finally {
      isLoadingMore.value = false;
    }
  }
}