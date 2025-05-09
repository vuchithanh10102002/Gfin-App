import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';

import '../../../utils/colorApp.dart';
import '../widgets/text_input_container.dart';

class UpdatePassword extends StatefulWidget {
  const UpdatePassword({super.key});

  @override
  _UpdatePasswordState createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {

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
        event: () {},
        title: 'Cập nhật mật khẩu',
        widget: Container(
          height: bodyHeight,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 40),
                TextInputContainer(
                  label: 'Mật khẩu hiện tại',
                  textHint: 'Nhập mật khẩu hiện tại',
                  requiredValue: true,
                  event: () {},
                  icon: SvgPicture.asset(
                    'assets/icons/eye-off.svg',
                    width: 16,
                    fit: BoxFit.cover,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFFACB5BB),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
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
                TextInputContainer(
                  label: 'Mật khẩu mới',
                  textHint: 'Nhập mật khẩu mới',
                  requiredValue: true,
                  event: () {},
                  icon: SvgPicture.asset(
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
                  label: 'Nhập lại mật khẩu mới',
                  textHint: 'Nhập lại mật khẩu mới',
                  requiredValue: true,
                  event: () {},
                  icon: SvgPicture.asset(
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
            ),
          ),
        )


    );
  }


}