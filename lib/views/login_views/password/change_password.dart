import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/login_views_controller/password/changePasswordController.dart';
import 'package:get/get.dart';

import '../../widgets/screen_container.dart';
import '../../widgets/text_input_container.dart';

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});

  final ChangePasswordController _changePasswordController = Get.put(ChangePasswordController());

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ScreenContainer(
      title: 'Đặt lại mật khẩu',
      button_title: 'Xong',
      event: () {
        _changePasswordController.validate(
          _passwordController.text,
          _confirmPasswordController.text
        );
      },
      widget: Column(
        children: [
          const SizedBox(height: 24),
          Obx(
            () => TextInputContainer(
              controller: _passwordController,
              label: 'Mật khẩu',
              textHint: 'Nhập mật khẩu',
              requiredValue: true,
              error: _changePasswordController.formError.value.password.isNotEmpty,
              errorText: _changePasswordController.formError.value.password,
              isPassword: !_changePasswordController.showPassword.value,
              event: _changePasswordController.handleShowPassword,
              icon: SvgPicture.asset(
                // true
                //     ? 'assets/icons/eye-off.svg'
                //     : 'assets/icons/eye_slash_fill_icon.svg',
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
              controller: _confirmPasswordController,
              label: 'Nhập lại mật khẩu',
              textHint: 'Nhập lại mật khẩu',
              requiredValue: true,
              error: _changePasswordController.formError.value.confirmPassword.isNotEmpty,
              errorText: _changePasswordController.formError.value.confirmPassword,
              isPassword: !_changePasswordController.showConfirmPassword.value,
              event: _changePasswordController.handleShowConfirmPassword,
              icon: SvgPicture.asset(
                // true
                //     ? 'assets/icons/eye-off.svg'
                //     : 'assets/icons/eye_slash_fill_icon.svg',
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
      )
    );
  }
}
