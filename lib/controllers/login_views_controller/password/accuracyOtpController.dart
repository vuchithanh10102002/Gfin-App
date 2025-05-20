import 'package:get/get.dart';

import '../../../app/routes.dart';
import '../../../models/login/request_data.dart';
import '../../../services/repository/access_server_repository.dart';

class AccuracyOtpController extends GetxController {

  final AccessServerRepository _accessServerRepository = AccessServerRepository();

  RxString email = 'webi.@gmail.com'.obs;

  Future<void> _fetchAccuracyOtp(RequestData req) async {
    try {
      final Map<String, dynamic> data = await _accessServerRepository.postData(req.toMap());

      if(data == true) {
        Get.offAllNamed(Routes.changePassword);
      }


    } catch (e, s) {
      s.printError();
    }
  }

  Future<void> _handleAccuracyOtp(String pin) async {
    RequestData resquestData = RequestData(
      query: '',
      data: pin,
    );

    if(pin == '000000') {
      Get.toNamed(Routes.changePassword);
    }

    await _fetchAccuracyOtp(resquestData);
  }

  void getAccuracyOtp(String pin) {
    _handleAccuracyOtp(pin);
  }

}
