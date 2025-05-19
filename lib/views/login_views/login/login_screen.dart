import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/views/widgets/button_login_with.dart';
import 'package:gfin/views/widgets/button_primary.dart';

import '../../../utils/colorApp.dart';
import '../../widgets/screen_container.dart';
import '../../widgets/text_input_container.dart';
import '../register/register.dart';
import 'login.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ScreenContainer(
      widget:
        Container(
            // height: _currentIndex == 0 ? 547 : 850,
          margin: const EdgeInsets.only(bottom: 9),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              DefaultTabController(
                length: 2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: ColorApp.backgroundGrey,
                        border: Border.all(
                          color: ColorApp.backgroundGrey,
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      height: 40,
                      child: TabBar(
                        onTap: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        padding: EdgeInsets.zero,
                        labelPadding: EdgeInsets.zero,
                        isScrollable: false,
                        indicator: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        indicatorColor: Colors.transparent,
                        labelColor: ColorApp.textThird,
                        dividerColor: Colors.transparent,
                        unselectedLabelColor: ColorApp.textSecond,
                        indicatorSize: TabBarIndicatorSize.tab,
                        tabs: [
                          Tab(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width / 2,
                              height: 34,
                              child: const Center(
                                  child: Text('Đăng nhập',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                              ),
                            ),
                          ),
                          Tab(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width / 2,
                              height: 34,
                              child: const Center(
                                  child: Text('Đăng ký',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  )
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Visibility(
                visible: _currentIndex == 0,
                child: const Login(),
              ),
              Visibility(
                visible: _currentIndex == 1,
                child: const Register(),
              ),
            ],
          )

        )
    );
  }
}