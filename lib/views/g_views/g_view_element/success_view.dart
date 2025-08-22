import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_list_controller.dart';
import 'package:intl/intl.dart';

import '../../../app/routes.dart';
import '../../../controllers/g_controllers/ruttien_controller.dart';
import '../../../controllers/home_controllers/home_controller.dart';
import '../../../utils/colorApp.dart';

class SuccessView extends StatefulWidget {
  const SuccessView({super.key});

  @override
  _SuccessViewState createState() => _SuccessViewState();
}

class _SuccessViewState extends State<SuccessView> {
  final RuttienController ruttienController = Get.find<RuttienController>();
  final HomeController homeController = Get.find<HomeController>();
  final CategoryListController categoryListController = Get.find<CategoryListController>();
  final UserController userController = Get.find<UserController>();


  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###');
    final now = DateTime.now();
    final date = DateFormat('HH:mm - dd/MM/yyyy').format(now);
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('assets/images/success.png'),
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter
              ),
              color: Colors.transparent
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 69),
                    SvgPicture.asset(
                      'assets/icons/congratz.svg',
                    ),
                    SizedBox(height: 71),
                    Text(
                      'YÊU CẦU RÚT TIỀN ĐÃ ĐƯỢC Gửi đi'.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.55,
                        fontWeight: FontWeight.w700
                      ),
                    ),
                    SizedBox(height: 8),
                    Obx(
                        () => RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '${formatter.format(ruttienController.money.value ?? 0)}',
                                style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    height: 1.33,
                                    color: ColorApp.textGreen
                                ),
                              ),
                              const  TextSpan(
                                text: 'đ',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  height: 1.33,
                                  color: ColorApp.textGreen,
                                  decoration: TextDecoration.underline,
                                  decorationColor: ColorApp.textGreen,
                                  decorationThickness: 1.0,
                                ),
                              ),
                            ],
                          ),
                        )
                    ),
                    SizedBox(height: 15),
                    Container(
                      width: 277,
                      child: const Text(
                        'Bạn vui lòng chờ ít giây để chúng tôi thực hiện chuyển tiền tới tài khoản của bạn.',
                        style: TextStyle(
                            fontSize: 14,
                            height: 1.43,
                            letterSpacing: -0.17,
                            color: ColorApp.textGrey3
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white
                      ),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Dịch vụ',
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.43,
                                  fontWeight: FontWeight.w500,
                                  color: ColorApp.textGrey2
                                ),
                              ),
                              Text(
                                'Rút tiền về tài khoản ngân hàng',
                                style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w500
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const  Text(
                                'Thời gian',
                                style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w500,
                                    color: ColorApp.textGrey2
                                ),
                              ),
                              Text(
                                date,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.43,
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),

        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 20),
              color: Colors.transparent,
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          // homeController.currentPage.value = 3;
                          Get.offAllNamed(Routes.home, arguments: {
                            'initialTab': 3
                          });
                          userController.handleGetUser();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: ColorApp.main, width: 1),
                          ),
                          elevation: 0,
                          shadowColor: Colors.transparent,
                        ),
                        child: const Text(
                          'Giao dịch mới',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.75,
                              color: ColorApp.main
                          ),
                        )
                      ),
                    )
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.offAllNamed(Routes.home);
                          homeController.currentPage.value = 0;
                          homeController.pageController = PageController(initialPage: 0);
                          categoryListController.reloadAllData();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorApp.main,
                          padding: EdgeInsets.symmetric(horizontal: 0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                          shadowColor: Colors.transparent,
                        ),
                        child: const Text(
                          'Màn hình chính',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.75,
                              color: Colors.white
                          ),
                        )
                      ),
                    )
                  ),
                ],
              ),
            )
        )
      ],
    );
  }
}