import 'dart:convert';

import 'package:get/get.dart';
import 'package:gfin/models/login/request_data.dart';

import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class SearchPortfolioController extends GetxController {

  final Rx<ApiResponse<Map<String, dynamic>>> searchList =
      ApiResponse<Map<String, dynamic>>.completed(null).obs;
  final RxBool checkSearch = false.obs;

  final AccessServerRepository _accessServerRepository = AccessServerRepository();

  void setSearchList(ApiResponse<Map<String, dynamic>> req) {
    searchList.value = req;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Future<void> fetchSearchPortfolio(RequestData req) async {
    setSearchList(ApiResponse.loading());
    try {
      final Map<String, dynamic> response = await _accessServerRepository.postData(req.toMap());

      print(response);
      setSearchList(ApiResponse.completed(response));
    } catch (e) {
      print(e.toString());
      setSearchList(ApiResponse.error(e.toString()));
    }
  }

  Future<void> handleSearchPortfolio(String search, {int page = 1, String owner_id = '', dynamic trending = null}) async {
    RequestData requestData = RequestData(
        query: 'portfolio_search',
        data: jsonEncode({
          'page': page,
          'trending_id': trending,
          'owner_id': owner_id,
          'key': search
        })
    );



    await fetchSearchPortfolio(requestData);
  }



}