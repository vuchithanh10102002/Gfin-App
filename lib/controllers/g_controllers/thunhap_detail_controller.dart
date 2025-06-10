import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:gfin/services/repository/access_server_repository.dart';
import 'package:gfin/services/response/api_response.dart';

class ThunhapDetailController extends GetxController {
  final AccessServerRepository accessServerRepository =
      AccessServerRepository();

  final Rx<ApiResponse<Map<String, dynamic>>> incomeDetailRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final RxList<Map<String, dynamic>> incomeDetails =
      <Map<String, dynamic>>[].obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool isFirstLoading = true.obs;
  final RxBool hasMoreData = true.obs;
  RxInt currentPage = 1.obs;

  void setIncomeDetailRes(ApiResponse<Map<String, dynamic>> res) {
    incomeDetailRes.value = res;
  }

  @override
  void onInit() {
    super.onInit();
  }

  void resetPagination() {
    currentPage.value = 1;
    incomeDetails.clear();
    hasMoreData.value = true;
    isFirstLoading.value = true;
    // Reset response data
    setIncomeDetailRes(ApiResponse<Map<String, dynamic>>.completed(null));
  }

  Future<void> fetchIncomeDetail(String year, String portFolioId,
      {bool isLoadMore = false}) async {
    if (!isLoadMore) {
      setIncomeDetailRes(ApiResponse.loading());
      resetPagination();
    } else {
      if (!hasMoreData.value || isLoadingMore.value) return;
      isLoadingMore.value = true;
    }

    try {
      RequestData req = RequestData(
          query: 'income_detail',
          data: jsonEncode({
            'year': year,
            'portfolio_id': portFolioId,
            'page': currentPage.value,
          }));

      print(req);
      final response = await accessServerRepository.postData(req.toMap());

      if (response != null) {
        // response là Map chứ không phải response['data']
        List<Map<String, dynamic>> formattedData = [];

        response.forEach((key, value) {
          String amount = value.toString();
          // Format số tiền với dấu phân cách hàng nghìn
          if (double.tryParse(amount) != null) {
            double numericAmount = double.parse(amount);
            amount = numericAmount.toStringAsFixed(0).replaceAllMapped(
                RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                (Match m) => '${m[1]},');
          }

          formattedData.add({
            'time': key,
            'amount': amount,
            'rawAmount': value,
          });
        });

        // Sắp xếp theo ngày giảm dần
        formattedData.sort((a, b) {
          DateTime dateA = _parseDate(a['time'].toString());
          DateTime dateB = _parseDate(b['time'].toString());
          return dateB.compareTo(dateA);
        });

        if (formattedData.isEmpty) {
          hasMoreData.value = false;
        } else {
          incomeDetails.addAll(formattedData);
          currentPage.value++;
        }

        setIncomeDetailRes(ApiResponse.completed(response));
      }
    } catch (e) {
      setIncomeDetailRes(ApiResponse.error('Failed to fetch income detail'));
    } finally {
      isLoadingMore.value = false;
      isFirstLoading.value = false;
    }
  }

  DateTime _parseDate(String dateStr) {
    List<String> parts = dateStr.split('/');
    if (parts.length == 3) {
      return DateTime(
        int.parse(parts[2]), // năm
        int.parse(parts[1]), // tháng
        int.parse(parts[0]), // ngày
      );
    }
    return DateTime.now();
  }

  bool get canLoadMore => hasMoreData.value && !isLoadingMore.value;
}
