import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/g_controllers/ruttien_controller.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:intl/intl.dart';
import 'package:pinput/pinput.dart';
import 'package:get/get.dart';

import '../../../app/routes.dart';
import '../../../controllers/login_views_controller/password/accuracyOtpController.dart';
import '../../../utils/colorApp.dart';


class XacnhanView extends StatefulWidget {
  const XacnhanView({super.key});

  @override
  _XacnhanViewState createState() => _XacnhanViewState();
}

class _XacnhanViewState extends State<XacnhanView> {




  void showPasswordSheet(BuildContext context, void Function(String password) onConfirm) {
    final TextEditingController _controller = TextEditingController();
    bool obscure = true;

    final defaultPinTheme = PinTheme(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(width: 1, color: ColorApp.borderColor13)
      ),
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
                top: 6, left: 20, right: 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: ColorApp.backgroundGrey14
                    ),
                  ),
                  SizedBox(height: 28),
                  const Text(
                    'Nhập mật khẩu',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      letterSpacing: -0.2
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 37, 133, 0.14),
                          offset: Offset(0, 8),
                          blurRadius: 20,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Nhập mật khẩu G-Finance để rút tiền',
                          style: TextStyle(
                            fontSize: 14,
                            letterSpacing: -0.2,
                            height: 1.71,
                            color: ColorApp.textGrey2
                          ),
                        ),
                        SizedBox(height: 24),
                        Pinput(
                          length: 6,
                          obscureText: true,
                          showCursor: false,
                          separatorBuilder: (index) => const SizedBox(width: 24),
                          defaultPinTheme: defaultPinTheme,
                          autofocus: true,
                          onCompleted: (value) {
                            Get.toNamed(Routes.successView);
                          },
                        ),
                        SizedBox(height: 24),
                        GestureDetector(
                          child: const Text(
                            'Quên mật khẩu?',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: -0.2,
                                height: 1.71,
                                color: ColorApp.main
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  GestureDetector(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/vantay.svg',
                          width: 20,
                        ),
                        const Text(
                          'Sử dụng vân tay',
                          style: TextStyle(
                              fontSize: 14,
                              height: 1.43,
                              letterSpacing: -0.2
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###');
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    final RuttienController ruttienController = Get.find<RuttienController>();
    final AccuracyOtpController accuracyOtpController = Get.put(AccuracyOtpController());
    final UserController userController = Get.find<UserController>();

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return ScreenContainer(
        button_title: 'Xác nhận',
        event: () {
          // showPasswordSheet(context, (password) {
          // });
          accuracyOtpController.email.value = userController.userRes.value.data!.email;
          accuracyOtpController.handleAccuracyOtpCashOut();
        },
        bg_color: Colors.white,
        padding: 16,
        title: 'Xác nhận',
        widget: Container(
          height: bodyHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Dịch vụ',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.43,
                      color: ColorApp.colorGrey4
                    ),
                  ),
                  Text(
                    'Rút tiền về tài khoản ngân hàng',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 1.25,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Nguồn tiền',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.43,
                        color: ColorApp.colorGrey4
                    ),
                  ),
                  Text(
                    'Tài khoản G-Finance',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.25,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Số tiền',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.43,
                        color: ColorApp.colorGrey4
                    ),
                  ),
                  Obx(
                      () {
                        return Text(
                          '${formatter.format(ruttienController.money.value ?? 0)}đ',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            height: 1.25,
                          ),
                        );
                      }
                  )

                ],
              ),
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Phí giao dịch',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.43,
                        color: ColorApp.colorGrey4
                    ),
                  ),
                  Text(
                    'Miễn phí',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.25,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Dash(
                      direction: Axis.horizontal,
                      length: constraints.maxWidth,
                      dashLength: 4,
                      dashColor: ColorApp.borderColor13,
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'TỔNG TIỀN',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.43,
                        color: ColorApp.colorGrey4
                    ),
                  ),
                  Obx(
                      () {
                        return Text(
                          '${formatter.format(ruttienController.money.value ?? 0)}đ',
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              height: 1.25,
                              color: ColorApp.colorGreen
                          ),
                        );
                      }
                  )

                ],
              ),
            ],
          ),
        )
    );
  }


}