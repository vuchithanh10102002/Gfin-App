import 'dart:ffi';

import 'package:get/get.dart';
import 'package:gfin/configs/configs.dart';
import 'package:gfin/controllers/login_views_controller/password/accuracyOtpController.dart';
import 'package:gfin/models/login/request_data.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../app/routes.dart';
import '../../services/repository/access_server_repository.dart';
import '../../services/response/api_response.dart';
import '../../views/widgets/select_2.dart';
// import 'package:vn_payment_gen/vn_payment_gen.dart';

class RuttienController extends GetxController {
  final AccessServerRepository accessServerRepository = AccessServerRepository();
  final AccuracyOtpController accuracyOtpController = Get.put(AccuracyOtpController());

  final Rx<ApiResponse<List<SelectItem>>> banksRes =
      ApiResponse<List<SelectItem>>.completed(null).obs;

  final Rx<ApiResponse<String>> cashOutToken =
      ApiResponse<String>.completed(null).obs;

  final Rx<String> otp = ''.obs;
  final Rx<String> token = ''.obs;
  final Rx<String> coin = ''.obs;

  final Rx<ApiResponse<String>> rutTienRes =
      ApiResponse<String>.completed(null).obs;

  final RxDouble money = 0.0.obs;
  final Rx<String> bank = ''.obs;
  final Rx<String> owner = ''.obs;
  final Rx<String> stk = ''.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  void initData() async {
    // await VnPaymentGen.init();
    await getBankList();
    // await getBankList2();
  }

  void setBanksRes(ApiResponse<List<SelectItem>> res) {
    banksRes.value = res;
  }

  void setCashOutTokenRes(ApiResponse<String> res) {
    cashOutToken.value = res;
  }

  void setRutTienRes(ApiResponse<String> res) {
    rutTienRes.value = res;
  }

  // Future<void> getBankList2() async {
  //   try {
  //     final response = await VnPaymentGen.instance.getBanks();
  //     print('ddddd');
  //     print(response);
  //     if (response.isSuccess) {
  //       final banks = response.data;
  //       banks.map((e) {
  //         print(e.name);
  //       });
  //       // Use bank data
  //     }
  //   } catch(e, s) {
  //     print('Error fetching banks from VietQR: $e');
  //   }
  // }

  Future<void> getBankList() async {
    setBanksRes(ApiResponse.loading());
    try {
      final response = await http.get(
        Uri.parse(Configs.bankApiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        if (jsonData['code'] == '00' && jsonData['data'] != null) {
          List<dynamic> banksJson = jsonData['data'];

          final List<SelectItem> bankItems = banksJson.map((bank) {
            return SelectItem(
              label: bank['shortName'] ?? bank['name'],
              iconAsset: '${bank['logo']}',
              // hoặc dùng iconUrl: bank['logo'] nếu muốn dùng URL
            );
          }).toList();

          setBanksRes(ApiResponse.completed(bankItems));
        }
      }
    } catch (e) {
      print('Error fetching banks from VietQR: $e');
      setBanksRes(ApiResponse.completed(null));
    }
  }

  Future<void> _fetchRequestCashout(RequestData req) async {
    setCashOutTokenRes(ApiResponse.loading());

    try {
      final data = await accessServerRepository.postData(req.toMap());
      token.value = data;
      Get.toNamed(Routes.ruttienView);
      setCashOutTokenRes(ApiResponse.completed(data));

    } catch(e, s) {
      s.printError();

      setCashOutTokenRes(ApiResponse.error(e.toString()));
    }
  }

  Future<void> _fetchRutTien(RequestData req) async {
    try {
      final data = await accessServerRepository.postData(req.toMap());

      Get.toNamed(Routes.successView);

    } catch(e, s) {
      s.printError();
    }
  }

  Future<void> handleCashOutToken(String g_coin) async {
      if(g_coin == '') {
        showDialogError(error: 'Vui lòng nhập số G muốn rút!');
        return ;
      }

      coin.value = g_coin;

      RequestData requestData = RequestData(
          query: 'cash_out_request',
          data: jsonEncode({
            'g_point': g_coin
          })
      );

      await _fetchRequestCashout(requestData);
  }

  Future<void> handleRutTien(String strPin) async {
    RequestData requestData = RequestData(
        query: 'cash_out_confirm',
        data: jsonEncode({
        'bank': bank.value,
        'owner': owner.value,
        'stk': stk.value,
        'g_point': coin.value,
        'otp': strPin,
        'token': token.value
        })
    );

    await _fetchRutTien(requestData);
  }

}