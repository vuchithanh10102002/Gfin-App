import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';

import '../../services/repository/access_server_repository.dart';


class RecommendController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  Future<void> _fetchSendRecommend(RequestData req) async {
    try {
      final data = await accessServerRepository.postData(req.toMap());

      Get.snackbar(
        'Thành công',
        'Đã gửi thông báo tới các người theo dõi!',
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

  Future<void> handleSendRecommend(int portfolioId, int stock_id, String title, String content) async {
    if(title == '') {
      showDialogError(error: 'Vui lòng nhập tiêu đề thông báo!');
      return ;
    }

    if(content == '') {
      showDialogError(error: 'Vui lòng nhập nội dung thông báo!');
      return ;
    }

    RequestData requestData = RequestData(
        query: 'send_recommendation',
        data: jsonEncode({
          'portfolio_id': portfolioId,
          'stock_id': stock_id,
          'title': title,
          'content': content
        })
    );

    _fetchSendRecommend(requestData);
  }
}