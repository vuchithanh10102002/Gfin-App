import 'package:flutter/material.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:get/get.dart';

import '../../../app/routes.dart';
import '../../../utils/colorApp.dart';
import '../../widgets/select_2.dart';
import '../../widgets/text_input_2.dart';


class RuttienView extends StatefulWidget {
  const RuttienView({super.key});

  @override
  _RuttienViewState createState() => _RuttienViewState();
}

class _RuttienViewState extends State<RuttienView> {
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  bool isDropdownOpened = false;
  List<bool> statusList = [true, false, true, false, true];
  int _currentIndex = 0;

  final List<SelectItem> bankItems = [
    SelectItem(
      label: 'Vietcombank',
      iconAsset: 'assets/images/vietcombank.png',
    ),
    // SelectItem(
    //   label: 'Techcombank',
    //   iconAsset: 'assets/icons/techcombank.svg',
    // ),
    // SelectItem(
    //   label: 'BIDV',
    //   iconAsset: 'assets/icons/bidv.svg',
    // ),
  ];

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
              SelectField(
                label: 'Ngân hàng thụ hưởng',
                items: bankItems,
              ),
              SizedBox(height: 16),
              TextInput2(
                label: 'Số tài khoản',
                controller: TextEditingController(),
              ),
              SizedBox(height: 16),
              TextInput2(
                label: 'Chủ tài khoản',
                controller: TextEditingController(),
              ),
              SizedBox(height: 16),
              TextInput2(
                label: 'Số tiền yêu cầu rút*',
                controller: TextEditingController(),
                suffixIcon: 'assets/icons/info-3.svg',
                tooltipMessage: 'Số dư hiện tại của bạn là: 1,960,000đ',
              ),
              SizedBox(height: 16),
              const Text(
                '*Số tiền rút tối thiểu là 200,000 VND',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                  color: ColorApp.textGrey2
                ),
              )
            ],
          ),
        )


    );
  }


}