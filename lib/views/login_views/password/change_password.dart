import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../widgets/screen_container.dart';
import '../../widgets/text_input_container.dart';

class ChangePassword extends StatelessWidget {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenContainer(
      title: 'Đặt lại mật khẩu',
      button_title: 'Xong', event: () {},
      widget: Column(
        children: [
          const SizedBox(height: 24),
          TextInputContainer(
            // controller: null,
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
        ],
      )
    );
  }
}
