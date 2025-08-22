import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:intl/intl.dart';

import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class HistoryController extends GetxController {
  final AccessServerRepository accessServerRepository =
  AccessServerRepository();

  //sort
  final RxBool checkMa = false.obs;
  final RxBool checkSan = false.obs;
  final RxBool checkLL = false.obs;
  final RxString sort = ''.obs;

  final RxString startDateStr = ''.obs;
  final RxString endDateStr = ''.obs;

  final Rx<ApiResponse<Map<String, dynamic>>> chartRes =
      ApiResponse<Map<String, dynamic>>.completed({}).obs;

  final Rx<ApiResponse<List<dynamic>>> stockChartRes =
      ApiResponse<List<dynamic>>.completed([]).obs;

  void setChartRes(ApiResponse<Map<String, dynamic>> res) {
    chartRes.value = res;
  }

  void setStockChartRes(ApiResponse<List<dynamic>> res) {
    stockChartRes.value = res;
  }

  Future<void> _fetchGetHistoryPortfolio(RequestData req) async {
    setChartRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());
      setChartRes(ApiResponse.completed(data));

    } catch(e, s) {
      s.printError();
    }
  }

  Future<void> _fetchGetStockHistory(RequestData req) async {
    setStockChartRes(ApiResponse.loading());
    try {
      final data = await accessServerRepository.postData(req.toMap());
      setStockChartRes(ApiResponse.completed(data));

    } catch(e, s) {
      s.printError();
    }
  }

  Future<void> handleGetHistoryPortfolio(int id, String date) async {
    if(date == '') {
      date = getCurrentWeekRange();
    }

    RequestData requestData = RequestData(
        query: 'portfolio_history',
        data: jsonEncode({
          'portfolio_id': id,
          'timerange': date
        })
    );

    await _fetchGetHistoryPortfolio(requestData);
  }

  Future<void> handleGetStockHistory(int id, String date) async {
    if(date == '') {
      date = getCurrentWeekRange();
    }

    RequestData requestData = RequestData(
        query: 'user_stock_history',
        data: jsonEncode({
          'portfolio_id': id,
          'timerange': date,
          'sort': sort.value
        })
    );

    await _fetchGetStockHistory(requestData);
  }

  String getCurrentWeekRange() {
    DateTime now = DateTime.now();
    DateTime oneWeekAgo = now.subtract(const Duration(days: 7));

    String formatter = 'd/M/yyyy';
    String startDate = DateFormat(formatter).format(oneWeekAgo);
    String endDate = DateFormat(formatter).format(now);

    return '$startDate - $endDate';
  }

  void changeSort(int id) {
    if(startDateStr.value != '' && endDateStr.value != '') {
      handleGetStockHistory(id, '${startDateStr.value} - ${endDateStr.value}');
    } else {
      handleGetStockHistory(id, '');
    }
  }

}