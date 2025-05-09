import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:pinput/pinput.dart';
import 'package:get/get.dart';

import '../../../../app/routes.dart';
import '../../../../utils/colorApp.dart';


class XacthucView extends StatefulWidget {
  const XacthucView({super.key});

  @override
  _XacthucViewState createState() => _XacthucViewState();
}

class _XacthucViewState extends State<XacthucView> {
  bool image = true;
  bool check = true;


  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return ScreenContainer(
        padding: 16,
        title: 'Xác thực tài khoản',
        event: () {
          Get.toNamed(Routes.xacthucNotifyView);
        },
        gradient: true,
        button_title: 'Gửi xác thực',
        widget: Container(
          height: bodyHeight,
          child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Tải giấy tờ lên',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.5
                          ),
                        ),
                        check ? Container(
                          height: 24,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorApp.colorRed,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              elevation: 0,
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              shadowColor: Colors.transparent,
                            ),
                            child: const Text(
                              'Yêu cầu xác thực',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  height: 1.66,
                                  color: Colors.white,
                                  letterSpacing: -0.2
                              ),
                            )
                          ),
                        ) :
                        Container(
                          height: 24,
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xFF7DC4FA),
                                Color(0xFF567DF6),
                                Color(0xFF7F56EF),
                              ],
                              stops: [0.0, 0.485, 1.0],
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/verify.svg',
                              ),
                              const SizedBox(width: 4),
                              const Text('Đã xác minh',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    letterSpacing: -0.2,
                                    height: 1.66
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 12),
                    const Text('Bắt buộc tải lên Căn cước Công dân',
                      style: TextStyle(
                        fontSize: 14,
                        letterSpacing: -0.28,
                        height: 1.43,
                        color: ColorApp.textFourth
                      ),
                    ),
                    SizedBox(height: 8),
                    const Text('Vui lòng tải lên 2 mặt Căn cước công dân hợp lệ gần nhất của bạn.',
                      style: TextStyle(
                          fontSize: 14,
                          height: 1.43,
                          color: ColorApp.colorGrey4
                      ),
                    ),
                    SizedBox(height: 8),
                    image ?
                      DottedBorder(
                      color: ColorApp.textGrey4,
                      strokeWidth: 1,
                      dashPattern: [4, 4],
                      borderType: BorderType.RRect,
                      radius: Radius.circular(12),
                      child: Container(
                        height: 198,
                        width: double.infinity,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            DottedBorder(
                                color: ColorApp.main,
                                strokeWidth: 1,
                                dashPattern: [3, 3],
                                borderType: BorderType.RRect,
                                radius: Radius.circular(100),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  padding: EdgeInsets.all(8),
                                  child: SvgPicture.asset(
                                      'assets/icons/upload.svg',
                                    width: 24,
                                  ),
                                )
                            ),
                            SizedBox(height: 4),
                            const Text(
                              'Mặt trước',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                height: 1.71,
                                letterSpacing: -0.28
                              ),
                            ),
                            SizedBox(height: 4),
                            const Text(
                              'Hình ảnh của bạn không lớn hơn 1,5 MB',
                              style: TextStyle(
                                  fontSize: 12,
                                  height: 1.5,
                                  letterSpacing: -0.28,
                                color: ColorApp.colorGrey5
                              ),
                            )
                          ],
                        ),
                      )
                    )
                      : Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 198,
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(width: 1, color: ColorApp.borderColor16),

                            ),
                            child: Image.asset('assets/images/cccd.png'),
                          ),
                          Positioned.fill(
                            child: Align(
                              alignment: Alignment.center,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: const Color.fromRGBO(0, 0, 0, 0.2),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        'assets/icons/upload-2.svg',
                                        width: 20,
                                        height: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                    ),
                    SizedBox(height: 8),
                    image ? DottedBorder(
                        color: ColorApp.textGrey4,
                        strokeWidth: 1,
                        dashPattern: [4, 4],
                        borderType: BorderType.RRect,
                        radius: Radius.circular(12),
                        child: Container(
                          height: 198,
                          width: double.infinity,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              DottedBorder(
                                  color: ColorApp.main,
                                  strokeWidth: 1,
                                  dashPattern: [3, 3],
                                  borderType: BorderType.RRect,
                                  radius: Radius.circular(100),
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    padding: EdgeInsets.all(8),
                                    child: SvgPicture.asset(
                                      'assets/icons/upload.svg',
                                      width: 24,
                                    ),
                                  )
                              ),
                              SizedBox(height: 4),
                              const Text(
                                'Mặt sau',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    height: 1.71,
                                    letterSpacing: -0.28
                                ),
                              ),
                              SizedBox(height: 4),
                              const Text(
                                'Hình ảnh của bạn không lớn hơn 1,5 MB',
                                style: TextStyle(
                                    fontSize: 12,
                                    height: 1.5,
                                    letterSpacing: -0.28,
                                    color: ColorApp.colorGrey5
                                ),
                              )
                            ],
                          ),
                        )
                    ) : Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 198,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(width: 1, color: ColorApp.borderColor16),

                          ),
                          child: Image.asset('assets/images/cccd.png'),
                        ),
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.center,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: const Color.fromRGBO(0, 0, 0, 0.2),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      'assets/icons/upload-2.svg',
                                      width: 20,
                                      height: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 8),
                  ],
                ),
              )
            ],
          ),
        )
    );
  }


}