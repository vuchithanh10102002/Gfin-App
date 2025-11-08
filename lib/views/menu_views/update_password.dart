import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/login_views_controller/password/accuracyOtpController.dart';
import 'package:gfin/controllers/login_views_controller/password/changePasswordController.dart';
import 'package:gfin/views/login_views/password/change_password.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:get/get.dart';

import '../../../utils/colorApp.dart';
import '../../app/routes.dart';
import '../../utils/validate.dart';
import '../widgets/show_dialog_error.dart';
import '../widgets/text_input_container.dart';

class UpdatePassword extends StatefulWidget {
  const UpdatePassword({super.key});

  @override
  _UpdatePasswordState createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {
  final passwordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final ChangePasswordController changePasswordController = Get.put(ChangePasswordController());
  final AccuracyOtpController _accuracyOtpController = Get.put(AccuracyOtpController());
  final UserController userController = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return ScreenContainer(
        bg_color: Colors.white,
        content_color: Colors.white,
        padding: 15,
        button_title: 'Lưu',
        event: () {
          changePasswordController.validateUpdatePass(passwordController.text, newPasswordController.text, confirmPasswordController.text);
        },
        title: 'Cập nhật mật khẩu',
        widget: Container(
          height: bodyHeight,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 40),
                Obx(
                  () => TextInputContainer(
                    controller: passwordController,
                    label: 'Mật khẩu hiện tại',
                    textHint: 'Nhập mật khẩu hiện tại',
                    requiredValue: true,
                    event: () {},
                    error: changePasswordController.formError.value.password.isNotEmpty,
                    errorText: changePasswordController.formError.value.password,
                    icon: SvgPicture.asset(
                      'assets/icons/eye-off.svg',
                      width: 16,
                      fit: BoxFit.cover,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFFACB5BB),
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      _accuracyOtpController.getAccuracyOtpChangePass(userController.userRes.value.data!.email);

                      _accuracyOtpController.checkResetPass.value = true;
                      _accuracyOtpController.checkCashOut.value = false;
                      _accuracyOtpController.checkRegister.value = false;
                      _accuracyOtpController.checkUpdateEmail.value = false;


                      Get.toNamed(Routes.accuracyOTP);
                    },
                    child: const Text(
                      'Quên mật khẩu ?',
                      style: TextStyle(
                        color: ColorApp.main,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.12
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Obx(
                    () => TextInputContainer(
                      controller: newPasswordController,
                      label: 'Mật khẩu mới',
                      textHint: 'Nhập mật khẩu mới',
                      requiredValue: true,
                      event: () {},
                      error: changePasswordController.formError.value.newPassword.isNotEmpty,
                      errorText: changePasswordController.formError.value.newPassword,
                      icon: SvgPicture.asset(
                        'assets/icons/eye-off.svg',
                        width: 16,
                        fit: BoxFit.cover,
                        colorFilter: const ColorFilter.mode(
                          Color(0xFFACB5BB),
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                ),
                const SizedBox(height: 16),
                Obx(
                  () => TextInputContainer(
                    controller: confirmPasswordController,
                    label: 'Nhập lại mật khẩu mới',
                    textHint: 'Nhập lại mật khẩu mới',
                    requiredValue: true,
                    event: () {},
                    error: changePasswordController.formError.value.confirmPassword.isNotEmpty,
                    errorText: changePasswordController.formError.value.confirmPassword,
                    icon: SvgPicture.asset(
                      'assets/icons/eye-off.svg',
                      width: 16,
                      fit: BoxFit.cover,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFFACB5BB),
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                ),
              ],
            ),
          ),
        )


    );
  }


}