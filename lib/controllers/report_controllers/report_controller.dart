import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/login/request_data.dart';
import '../../services/repository/access_server_repository.dart';

class ReportController extends GetxController {
  final RxString selectedReport = ''.obs;
  final RxString content = ''.obs;
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  Future<void> _fetchSendReport(RequestData req) async {
    try {
      final data = await accessServerRepository.postData(req.toMap());

      Get.snackbar(
        'Thành công',
        'Gửi báo cáo thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );



    } catch(e, s) {
      s.printError();
    }
  }

  Future<void> _fetchSendReportUser(RequestData req) async {
    try {
      final data = await accessServerRepository.postData(req.toMap());

      Get.snackbar(
        'Thành công',
        'Gửi báo cáo thành công!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );

    } catch(e, s) {
      s.printError();
    }
  }

  Future<void> handleSendReport(int id) async {
    RequestData requestData = RequestData(
        query: 'report_portfolio',
        data: jsonEncode({
          'portfolio_id': id,
          'content': selectedReport.value == 'Khác' ? content.value : selectedReport.value
        })
    );

    await _fetchSendReport(requestData);
  }

  Future<void> handleSendReportUser(int id) async {
    RequestData requestData = RequestData(
        query: 'report_user',
        data: jsonEncode({
          'user_id': id,
          'content': selectedReport.value == 'Khác' ? content.value : selectedReport.value
        })
    );

    await _fetchSendReportUser(requestData);
  }
}