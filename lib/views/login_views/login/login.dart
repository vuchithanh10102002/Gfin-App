import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/login_views_controller/login/loginController.dart';

import 'package:gfin/views/widgets/button_login_with.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import '../../../app/routes.dart';
import '../../../utils/colorApp.dart';
import '../../widgets/text_input_container.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool rememberPass = false;
  final LoginController _loginViewModel = Get.put(LoginController());

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


  @override
  Widget build(BuildContext context) {

    return Column(
      children: [
        ButtonLoginWith(title: 'Đăng nhập bằng Google', icon: 'assets/icons/google.svg', event: () {}),
        const SizedBox(height: 12),
        ButtonLoginWith(title: 'Đăng nhập bằng Facebook', icon: 'assets/icons/facebook.svg', event: () {}),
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
        Obx(
          () => TextInputContainer(
            controller: _emailController,
            label: 'Email',
            textHint: 'Nhập email',
            requiredValue: true,
            error: _loginViewModel.formError.value.email.isNotEmpty,
            errorText: _loginViewModel.formError.value.email,
            event: () {},
          ),
        ),
        const SizedBox(height: 16),
        Obx(
            () => TextInputContainer(
              controller: _passwordController,
              label: 'Mật khẩu',
              textHint: 'Nhập mật khẩu',
              requiredValue: true,
              isPassword: true,
              error: _loginViewModel.formError.value.password.isNotEmpty,
              errorText: _loginViewModel.formError.value.password,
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
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 30,
                  height: 11,
                  child: Checkbox(
                    value: rememberPass,
                    onChanged: (bool? value) {
                      setState(() {
                        rememberPass = value ?? false;
                      });
                    },
                    side: const BorderSide(
                        color: ColorApp.textGrey,
                        width: 1.5
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const SizedBox(width: 4),
                const Text(
                  'Nhớ mật khẩu',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: ColorApp.textGrey,
                    letterSpacing: -0.12
                  ),
                )
              ],
            ),
            GestureDetector(
              onTap: () {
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
            )
          ],
        ),
        const SizedBox(height: 20),
        ButtonPrimary(
            title: 'Đăng nhập',
            event: () {
              _loginViewModel.validate(
                _emailController.text,
                _passwordController.text,
              );
            }
        )
      ],
    );
  }

}