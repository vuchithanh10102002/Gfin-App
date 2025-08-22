import 'package:flutter/material.dart';
import 'package:gfin/controllers/g_controllers/ruttien_controller.dart';
import 'package:gfin/controllers/login_views_controller/password/accuracyOtpController.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../app/routes.dart';
import '../../../controllers/g_controllers/qlthunhap_controller.dart';
import '../../../utils/colorApp.dart';
import '../../widgets/select_2.dart';
import '../../widgets/text_input_2.dart';


class RuttienView extends StatefulWidget {
  const RuttienView({super.key});

  @override
  _RuttienViewState createState() => _RuttienViewState();
}

class _RuttienViewState extends State<RuttienView> {
  String? selectedValue;
  bool isDropdownOpened = false;
  List<bool> statusList = [true, false, true, false, true];
  int _currentIndex = 0;
  final NumberFormat currencyFormat = NumberFormat('#,###');
  final RuttienController ruttienController = Get.put(RuttienController());
  final QLThuNhapController qlThuNhapController = Get.put(QLThuNhapController());


  final TextEditingController stk = TextEditingController();
  final TextEditingController chutk = TextEditingController();
  final TextEditingController tienrut = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return ScreenContainer(
        button_title: 'Yêu cầu rút tiền',
        event: () {
          ruttienController.owner.value = chutk.text;
          ruttienController.stk.value = stk.text;
          // accuracyOtpController.handleAccuracyOtpCashOut();
          Get.toNamed(Routes.xacnhanView);
        },
        bg_color: Colors.white,
        content_color: ColorApp.backgroundGrey13,
        gradient: true,
        padding: 15,
        title: 'Rút tiền',
        widget: Container(
          height: bodyHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Obx(
                () => SelectField(
                  label: 'Ngân hàng thụ hưởng',
                  items: ruttienController.banksRes.value.data ?? [],
                  onChanged: (selectedBank) {
                    ruttienController.bank.value = selectedBank.label;
                  },
                )
              ),
              SizedBox(height: 16),
              TextInput2(
                label: 'Số tài khoản',
                controller: stk,
              ),
              SizedBox(height: 16),
              TextInput2(
                label: 'Chủ tài khoản',
                controller: chutk,
              ),
              SizedBox(height: 16),
              Obx(
                  () {
                    final formatter = NumberFormat('#,###');
                    tienrut.text = formatter.format(ruttienController.money.value ?? 0);

                    return TextInput2(
                      label: 'Số tiền yêu cầu rút*',
                      keyboardType: TextInputType.number,
                      controller: tienrut,
                      suffixIcon: 'assets/icons/info-3.svg',
                      tooltipMessage: 'Số dư hiện tại của bạn là: ${currencyFormat.format(qlThuNhapController.thunhapRes.value
                          .data?['provisional_balance'] ?? 0)}đ',
                      maxValue: qlThuNhapController.thunhapRes.value
                          .data?['provisional_balance'] ?? 0,
                    );
                  }
              ),
              // SizedBox(height: 16),
              // const Text(
              //   '*Số tiền rút tối thiểu là 200,000 VND',
              //   style: TextStyle(
              //     fontSize: 12,
              //     fontWeight: FontWeight.w500,
              //     fontStyle: FontStyle.italic,
              //     color: ColorApp.textGrey2
              //   ),
              // )
            ],
          ),
        )


    );
  }


}