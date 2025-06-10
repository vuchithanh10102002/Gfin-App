import 'package:get/get.dart';
import 'package:gfin/configs/configs.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../services/response/api_response.dart';
import '../../views/widgets/select_2.dart';

class RuttienController extends GetxController {
  final Rx<ApiResponse<List<SelectItem>>> banksRes =
      ApiResponse<List<SelectItem>>.completed(null).obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  void initData() async {
    await getBankList();
  }

  void setBanksRes(ApiResponse<List<SelectItem>> res) {
    banksRes.value = res;
  }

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

}