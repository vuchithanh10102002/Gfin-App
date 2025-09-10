import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';

import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';
import '../../views/widgets/show_dialog_error.dart';

class SendRateController extends GetxController {
  final RxInt rate = 0.obs;
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final Rx<ApiResponse<Map<String, dynamic>>> rateRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  final Rx<ApiResponse<Map<String, dynamic>>> sendRateRes =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;

  void setRateRes(ApiResponse<Map<String, dynamic>> res) {
    rateRes.value = res;
  }

  void setSendRateRes(ApiResponse<Map<String, dynamic>> res) {
    sendRateRes.value = res;
  }

  Future<void> _fetchGetRateDetail(RequestData req) async {
    setRateRes(ApiResponse.loading());
    try {
      Map<String, dynamic> data = await accessServerRepository.postData(req.toMap());
      setRateRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
    }
  }

  Future<void> _fetchSendRate(RequestData req) async {
    setSendRateRes(ApiResponse.loading());
    try {
      Map<String, dynamic> data = await accessServerRepository.postData(req.toMap());

      if(data['status'] == 0) {
        showDialogError(error: data['msg']);
      } else {
        Get.snackbar(
          'Thành công',
          'Gửi đánh giá thành công!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
          icon: const Icon(Icons.check_circle, color: Colors.white),
        );

        rate.value = 0;

        setSendRateRes(ApiResponse.completed(data));
      }


    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> handleGetRateDetail(int id) async {
    RequestData requestData = RequestData(
        query: 'rate_detail',
        data: jsonEncode({
          'portfolio_id': id
        })
    );

    await _fetchGetRateDetail(requestData);
  }

  Future<void> handleSendRateDetail(int id) async {
    if(rate.value == 0) {
      showDialogError(error: 'Vui lòng chọn số sao đánh giá!');
      return ;
    }

    RequestData requestData = RequestData(
        query: 'rate_add',
        data: jsonEncode({
          'portfolio_id': id,
          'star': rate.value
        })
    );

    await _fetchSendRate(requestData);
  }
}