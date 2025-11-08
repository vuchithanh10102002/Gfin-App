import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:gfin/services/repository/access_server_repository.dart';
import 'package:gfin/services/response/api_response.dart';

class TrackingFeeController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final RxList<dynamic> transactions = <dynamic>[].obs;
  final RxList<dynamic> cashOuts = <dynamic>[].obs;

  final RxBool isLoading = false.obs;
  final RxBool isLoading2 = false.obs;

  final RxInt currentPage = 1.obs;
  final RxInt currentPage2 = 1.obs;

  final RxBool hasMore = true.obs;
  final RxBool hasMore2 = true.obs;

  final RxString currentFilter = ''.obs;
  final Rx<DateTime?> fromDate = Rx<DateTime?>(null);
  final Rx<DateTime?> toDate = Rx<DateTime?>(null);

  final Map<String, String> filterOptions = {
    '': 'Tất cả',
    'charge': 'Nạp G',
    'withdraw': 'Rút G', 
    'earn_fee': 'Nhận phí đăng ký danh mục',
    'pay_fee': 'Trả phí đăng ký danh mục',
    'cash_out': 'Rút tiền'
  };
  @override
  void onInit() {
    super.onInit();
    setCurrentDate();
    fetchHistoryTrackingFee();
    fetchHistoryCashOut();
  }

  void setCurrentDate() {
    DateTime now = DateTime.now();
    fromDate.value = DateTime(now.year, now.month, 1); // Ngày đầu tháng
    toDate.value = now; // Ngày hiện tại
    currentPage.value = 1;
  }

  Future<void> fetchHistoryTrackingFee({bool isLoadMore = false}) async {
    if (isLoading.value || (!isLoadMore && !hasMore.value)) return;

    isLoading.value = true;
    try {
      final dateFormat = DateFormat('d/M/y');
      RequestData req = RequestData(
        query: 'wallet_history',
        data: jsonEncode({
          'page': currentPage.value,
          'from': fromDate.value != null ? dateFormat.format(fromDate.value!) : '',
          'to': toDate.value != null ? dateFormat.format(toDate.value!) : '',
          'filter': currentFilter.value
        })
      );
      print(req);

      final response = await accessServerRepository.postData(req.toMap());


      // print(response);
      if (isLoadMore) {
        transactions.addAll(response);
      } else {
        transactions.value = response;
      }

      hasMore.value = response.length >= 10; // Giả sử mỗi page có 10 items
      if (hasMore.value) currentPage.value++;

    } catch (e) {
      print('Error fetching history tracking fee: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchHistoryCashOut({bool isLoadMore = false}) async {
    if (isLoading2.value || (!isLoadMore && !hasMore2.value)) return;

    isLoading2.value = true;
    try {
      final dateFormat = DateFormat('d/M/y');

      RequestData req = RequestData(
          query: 'cash_out_history',
          data: jsonEncode({
            'page': currentPage2.value,
            'from': fromDate.value != null ? dateFormat.format(fromDate.value!) : '',
            'to': toDate.value != null ? dateFormat.format(toDate.value!) : '',
          })
      );

      final response = await accessServerRepository.postData(req.toMap());

      if (isLoadMore) {
        cashOuts.addAll(response);
      } else {
        cashOuts.value = response;
      }

      hasMore2.value = response.length >= 10; // Giả sử mỗi page có 10 items
      if (hasMore2.value) currentPage2.value++;

    } catch (e) {
      print('Error fetching history tracking fee: $e');
    } finally {
      isLoading2.value = false;
    }
  }

  void setFilter(String filter) {
    if (currentFilter.value == filter) return;
    currentFilter.value = filter;
    currentPage.value = 1;
    hasMore.value = true;
    transactions.clear();
    fetchHistoryTrackingFee();
  }

  void setDateRange(DateTime? from, DateTime? to) {
    fromDate.value = from;
    toDate.value = to;
    currentPage.value = 1;
    hasMore.value = true;
    transactions.clear();
    fetchHistoryTrackingFee();
  }

  void setDateRange2(DateTime? from, DateTime? to) {
    fromDate.value = from;
    toDate.value = to;
    currentPage2.value = 1;
    hasMore.value = true;
    cashOuts.clear();
    fetchHistoryCashOut();
  }
}