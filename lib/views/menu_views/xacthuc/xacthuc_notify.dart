import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/colorApp.dart';
import '../../../app/routes.dart';


class XacthucNotify extends StatefulWidget {
  const XacthucNotify({super.key});

  @override
  _XacthucNotifyState createState() => _XacthucNotifyState();
}

class _XacthucNotifyState extends State<XacthucNotify> {
  bool check = false;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
            image: const AssetImage('assets/images/background_2.png'),
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Container(
            padding: EdgeInsets.fromLTRB(39, 112, 30, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 316,
                  child: Column(
                    children: [
                      Image.asset(
                          check ? 'assets/images/hourglass.png' : 'assets/images/error-1.png'
                      ),
                      SizedBox(height: 36),
                      Text(
                        check ? 'Đang chờ xác thực' : 'Thất bại',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            height: 1.6
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        check ? 'Thông tin căn cước của bạn đang được xem xét. Chúng tôi sẽ phản hồi bạn sớm nhất có thể với thông tin cập nhật về trạng thái tài khoản của bạn.' : 'Đã có lỗi xảy ra! Vui lòng thử lại.',
                        style: TextStyle(
                            fontSize: 16,
                            height: 1.5
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 80),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.toNamed(Routes.home);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorApp.main,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                      padding: EdgeInsets.symmetric(horizontal: 70),
                      shadowColor: Colors.transparent,
                    ),
                    child: const Text(
                      'Quay lại trang chủ',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.75,
                        fontWeight: FontWeight.w600,
                        color: Colors.white
                      ),
                    )
                  ),
                )

              ],
            ),
          ),
        ),
      )
    );
  }


}