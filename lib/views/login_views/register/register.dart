import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:gfin/views/widgets/button_login_with.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import '../../../utils/colorApp.dart';
import '../../widgets/text_input_container.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ButtonLoginWith(title: 'Đăng ký bằng Google', icon: 'assets/icons/google.svg', event: () {}),
        const SizedBox(height: 12),
        ButtonLoginWith(title: 'Đăng ký bằng Facebook', icon: 'assets/icons/facebook.svg', event: () {}),
        const SizedBox(height: 20),
        const Row(
          children: [
            Expanded(
              child: Divider(
                color: ColorApp.borderColor,
                thickness: 1,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Hoặc',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w500,
                    color: ColorApp.textSecond,
                    height: 1.16
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: ColorApp.borderColor,
                thickness: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        TextInputContainer(
          // controller: null,
          label: 'Họ và tên',
          textHint: 'Nhập họ và tên',
          requiredValue: true,
          // error: _loginViewModel.formError.value.email.isNotEmpty,
          // errorText: _loginViewModel.formError.value.email,
          event: () {},
        ),
        const SizedBox(height: 16),
        TextInputContainer(
          // controller: null,
          label: 'Email',
          textHint: 'Nhập email',
          requiredValue: true,
          // error: _loginViewModel.formError.value.email.isNotEmpty,
          // errorText: _loginViewModel.formError.value.email,
          event: () {},
        ),
        const SizedBox(height: 16),
        TextInputContainer(
          // controller: null,
          label: 'Số điện thoại',
          textHint: 'Nhập số điện thoại',
          requiredValue: false,
          // error: _loginViewModel.formError.value.email.isNotEmpty,
          // errorText: _loginViewModel.formError.value.email,
          event: () {},
        ),
        const SizedBox(height: 16),
        TextInputContainer(
          // controller: null,
          isPassword: true,
          label: 'Mật khẩu',
          textHint: 'Nhập mật khẩu',
          requiredValue: true,
          // error: _loginViewModel.formError.value.email.isNotEmpty,
          // errorText: _loginViewModel.formError.value.email,
          event: () {},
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
        ),
        const SizedBox(height: 16),
        TextInputContainer(
          // controller: null,
          isPassword: true,
          label: 'Nhập lại mật khẩu',
          textHint: 'Nhập lại mật khẩu',
          requiredValue: true,
          // error: _loginViewModel.formError.value.email.isNotEmpty,
          // errorText: _loginViewModel.formError.value.email,
          event: () {},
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
        ),
        const SizedBox(height: 16),
        TextInputContainer(
          // controller: null,
          label: 'Mã giới thiệu',
          textHint: 'Nhập mã giới thiệu',
          requiredValue: false,
          // error: _loginViewModel.formError.value.email.isNotEmpty,
          // errorText: _loginViewModel.formError.value.email,
          event: () {},
        ),
        const SizedBox(height: 20),
        ButtonPrimary(
            title: 'Đăng ký',
            event: () {}
        )
      ],
    );
  }

}