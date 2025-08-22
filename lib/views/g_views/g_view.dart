import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/views/element/popup_rut_g.dart';
import 'package:gfin/views/g_views/g_tab/qlthunhap_view.dart';
import 'package:gfin/views/g_views/g_tab/tracking_fee_view.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'dart:math' as math;

import '../../app/routes.dart';
import '../../utils/colorApp.dart';
import '../element/category_item.dart';

class GView extends StatefulWidget {
  const GView({super.key});

  @override
  _GViewState createState() => _GViewState();
}

class _GViewState extends State<GView> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool isDropdownOpened = false;
  String? selectedValue;
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  final UserController userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: true,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            flexibleSpace: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Ví G-Finance',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      Obx(
                          () => Text(
                            '${userController.userRes.value.data?.g_points ?? 0}',
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.5),
                          )
                      ),
                      SizedBox(width: 4),
                      SvgPicture.asset(
                        'assets/icons/coin.svg',
                        width: 28,
                      ),
                      SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(Routes.napG);
                        },
                        child: SvgPicture.asset(
                          'assets/icons/plus-3.svg',
                          width: 28,
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          body: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    color: Colors.white,
                    child: DefaultTabController(
                      length: 2,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TabBar(
                            onTap: (index) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                            padding: EdgeInsets.zero,
                            labelPadding: EdgeInsets.zero,
                            isScrollable: false,
                            indicatorColor: ColorApp.main,
                            labelColor: ColorApp.main,
                            dividerColor: Colors.transparent,
                            unselectedLabelColor: ColorApp.textGrey3,
                            indicatorSize: TabBarIndicatorSize.tab,
                            tabs: const [
                              Tab(
                                child: Text(
                                  'Phí theo dõi',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                              Tab(
                                child: Text(
                                  'Quản lý thu nhập',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  Visibility(
                      visible: _currentIndex == 0 ? true : false,
                      child: TrackingFeeView()),
                  Visibility(
                      visible: _currentIndex == 1 ? true : false,
                      child: QlthunhapView()),
                ],
              ),
            ),
          ),
        ));
  }
}
