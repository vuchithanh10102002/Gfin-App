import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';

import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';


class PackageController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final Rx<ApiResponse<dynamic>> packageRes =
      ApiResponse<dynamic>.completed(null).obs;

  final RxMap<String, dynamic> package = <String, dynamic>{}.obs;

  void setPackageRes(ApiResponse<dynamic> res) {
    packageRes.value = res;
  }

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  Future<void> initData() async {
    await _fetchGetPackageList();
  }

  Future<void> _fetchGetPackageList() async {
    RequestData requestData = RequestData(
        query: 'package_list',
        data: jsonEncode({
          'page': 1,
          'store': 'google_play'
        })
    );

    setPackageRes(ApiResponse.loading());

    try {
      final data = await accessServerRepository.postData(requestData.toMap());
      setPackageRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
      setPackageRes(ApiResponse.error(e.toString()));
    }
  }
}