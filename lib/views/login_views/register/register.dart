import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/login_views_controller/register/regisController.dart';
import 'package:get/get.dart';

import 'package:gfin/views/widgets/button_login_with.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import '../../../utils/colorApp.dart';
import '../../widgets/text_input_container.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final Regiscontroller _registerController = Get.put(Regiscontroller());

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ButtonLoginWith(title: 'Đăng ký bằng Google', icon: 'assets/icons/google.svg', event: () {}),
        // const SizedBox(height: 12),
        // ButtonLoginWith(title: 'Đăng ký bằng Facebook', icon: 'assets/icons/facebook.svg', event: () {}),
        // const SizedBox(height: 20),
        // const Row(
        //   children: [
        //     Expanded(
        //       child: Divider(
        //         color: ColorApp.borderColor,
        //         thickness: 1,
        //       ),
        //     ),
        //     Padding(
        //       padding: EdgeInsets.symmetric(horizontal: 16),
        //       child: Text(
        //         'Hoặc',
        //         style: TextStyle(
        //             fontSize: 12,
        //             fontWeight:
        //             FontWeight.w500,
        //             color: ColorApp.textSecond,
        //             height: 1.16
        //         ),
        //       ),
        //     ),
        //     Expanded(
        //       child: Divider(
        //         color: ColorApp.borderColor,
        //         thickness: 1,
        //       ),
        //     ),
        //   ],
        // ),
        // const SizedBox(height: 20),
        Obx(
            () => TextInputContainer(
              controller: _nameController,
              label: 'Họ và tên',
              textHint: 'Nhập họ và tên',
              requiredValue: true,
              error: _registerController.formError.value.name.isNotEmpty,
              errorText: _registerController.formError.value.name,
              event: () {},
            )
        ),
        const SizedBox(height: 16),
        Obx(
            () => TextInputContainer(
              controller: _emailController,
              label: 'Email',
              textHint: 'Nhập email',
              requiredValue: true,
              error: _registerController.formError.value.email.isNotEmpty,
              errorText: _registerController.formError.value.email,
              event: () {},
            )
        ),
        const SizedBox(height: 16),
        Obx(
            () => TextInputContainer(
              controller: _phoneController,
              label: 'Số điện thoại',
              textHint: 'Nhập số điện thoại',
              requiredValue: false,
              error: _registerController.formError.value.phone.isNotEmpty,
              errorText: _registerController.formError.value.phone,
              event: () {},
            )
        ),
        const SizedBox(height: 16),
        Obx(
            () => TextInputContainer(
              controller: _passwordController,
              isPassword: !_registerController.showPassword.value,
              label: 'Mật khẩu',
              textHint: 'Nhập mật khẩu',
              requiredValue: true,
              error: _registerController.formError.value.password.isNotEmpty,
              errorText: _registerController.formError.value.password,
              event: _registerController.handleShowPassword,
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
              isPassword: !_registerController.showConfirmPassword.value,
              label: 'Nhập lại mật khẩu',
              textHint: 'Nhập lại mật khẩu',
              requiredValue: true,
              error: _registerController.formError.value.confirmPassword.isNotEmpty,
              errorText: _registerController.formError.value.confirmPassword,
              event: _registerController.handleShowConfirmPassword,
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
        TextInputContainer(
          controller: _codeController,
          label: 'Mã giới thiệu',
          textHint: 'Nhập mã giới thiệu',
          requiredValue: false,
          event: () {},
        ),
        const SizedBox(height: 20),
        ButtonPrimary(
            title: 'Đăng ký',
            event: () {
              _registerController.validate(
                _nameController.text,
                _emailController.text,
                _phoneController.text,
                _passwordController.text,
                _confirmPasswordController.text,
                _codeController.text
              );
            }
        ),
        SizedBox(height: 20)
      ],
    );
  }

}