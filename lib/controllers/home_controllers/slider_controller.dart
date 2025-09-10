import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import 'package:get/get.dart';
import '../../models/login/request_data.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';

class SliderController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();

  final Rx<ApiResponse<Map<String, dynamic>>> sliders = ApiResponse<Map<String, dynamic>>.completed(null).obs;

  void setSlidersRes(ApiResponse<Map<String, dynamic>> res) {
    sliders.value = res;
  }

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  void initData() async {
    await fetchGetSliders();
  }

  Future<void> fetchGetSliders() async {
    setSlidersRes(ApiResponse.loading());
    RequestData requestData = RequestData(
        query: 'get_slider_data', data: ''
    );

    try {
      final Map<String, dynamic> data = await accessServerRepository.postData(requestData.toMap());
      // print(data);
      // List<String> notifyTitles = data
      //     .map((item) => item['title']?.toString() ?? '')
      //     .where((title) => title.isNotEmpty)
      //     .toList();

      setSlidersRes(ApiResponse.completed(data));
    } catch(e, s) {
      s.printError();
      setSlidersRes(ApiResponse.completed(null));
    }
  }
}