import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gfin/controllers/login_views_controller/splash/splash_controller.dart';

import '../../../services/response/api_status.dart';
import '../../../utils/colorApp.dart';
import '../../../utils/helper.dart';
import '../../widgets/show_dialog_error.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController _splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {

    print(Helper.checkLogin());
    print(_splashController.appIdResponse.value.status);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        // required
        if (_splashController.appIdResponse.value.status == Status.error) {
          showDialogError(error: _splashController.appIdResponse.value.message!);
        }

        // chi check neu user login
        if (Helper.checkLogin() && _splashController.userController.userRes.value.status ==
            Status.error) {
          showDialogError(
              error: _splashController.userController.userRes.value.message!);
        }

        if (!Helper.checkLogin() && _splashController.userController.userRes.value.status ==
            Status.completed) {
          _splashController.goToLogin();
        }

        if (Helper.checkLogin()) {
          _splashController.goToScreen();
        }

        return loading();
      }),
    );
  }

  Center loading() {
    return Center(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/images/background.png'),
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter
          ),
        ),
        child: Center(
          child: SvgPicture.asset('assets/icons/logo.svg'),
        ),
      ),
    );
  }
}