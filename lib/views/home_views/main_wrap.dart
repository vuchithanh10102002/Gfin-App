import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/home_controllers/home_controller.dart';
import 'package:gfin/controllers/home_controllers/slider_controller.dart';
import 'package:gfin/controllers/login_views_controller/login/loginGoogleController.dart';
import 'package:gfin/views/%20ranking_views/ranking_views.dart';
import 'package:gfin/views/category_views/category_list_views.dart';
import 'package:gfin/views/element/sidebar_filter.dart';
import 'package:gfin/views/g_views/g_view.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../controllers/home_controllers/category_controllers/category_follow_controller.dart';
import '../../controllers/home_controllers/category_controllers/category_list_controller.dart';
import '../../utils/colorApp.dart';
import 'home/home_screen.dart';

class MainWrap extends StatefulWidget {
  MainWrap({super.key, this.page = 0});

  int page;

  @override
  State<MainWrap> createState() => _MainWrapState();
}

class _MainWrapState extends State<MainWrap> {
  HomeController homeController = Get.put(HomeController());
  final CategoryFollowController categoryFollowController = Get.put(CategoryFollowController());
  final CategoryListController categoryListController = Get.put(CategoryListController());
  UserController userController = Get.put(UserController());
  final SliderController sliderController = Get.put(SliderController());
  final LoginGoogleController loginGoogleController = Get.put(LoginGoogleController());

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFE7F4EF),
            Color(0xFFDBDEF8),
            Color(0xFFFBFBFC),
          ],
          stops: [0.1218, 0.5221, 0.9734],
        ),
      ),
      child: SafeArea(
          child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        drawer: Drawer(
          clipBehavior: Clip.none,
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                transform: GradientRotation(151.63 * (3.1415926535 / 180)),
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFE8DBFF),
                ],
                stops: [0.0, 0.5552],
              ),
            ),
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(20, 44, 20, 36),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            clipBehavior: Clip.hardEdge,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100)),
                            child: Obx(() => userController
                                            .userRes.value.data?.avatar !=
                                        null &&
                                    userController
                                        .userRes.value.data!.avatar!.isNotEmpty
                                ? Image.network(
                                    userController.userRes.value.data!.avatar!,
                                    width: 64,
                                    height: 64,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                      'assets/images/user.png',
                                      width: 64,
                                      height: 64,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Image.asset('assets/images/user.png',
                                    width: 64, height: 64, fit: BoxFit.cover)),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Obx(() => Text(
                                        userController
                                                .userRes.value.data?.fullname ??
                                            '',
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600),
                                      )),
                                  const SizedBox(width: 8),
                                  if (userController
                                          .userRes.value.data?.level !=
                                      0 && userController
                                      .userRes.value.data?.level != null)
                                    SvgPicture.asset(
                                      'assets/icons/Vip${userController.userRes.value.data?.level}.svg',
                                      fit: BoxFit.cover,
                                    )
                                ],
                              ),
                              const SizedBox(height: 4),
                              Obx(() => Text(
                                    userController
                                            .userRes.value.data?.nickname ??
                                        '',
                                    style: const TextStyle(
                                        fontSize: 14,
                                        color: ColorApp.textGrey2),
                                  )),
                            ],
                          )
                        ],
                      ),
                    ),
                    Positioned(
                        top: 52,
                        right: -25,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(100),
                            ),
                            backgroundColor: Colors.white,
                            minimumSize: Size(40, 40), // đặt width, height
                            padding: EdgeInsets.zero,
                          ),
                          child: SvgPicture.asset(
                            'assets/icons/close.svg',
                            fit: BoxFit.cover,
                          ),
                        ))
                  ],
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16),
                        )),
                    child: Column(
                      children: [
                        Obx(() => _menuBarItem(
                            icon: 'security-safe',
                            title: 'Xác thực CCCD',
                            page: Routes.xacthucView,
                            isCccd: userController.userRes.value.data!
                                        .id_card_confirmed ==
                                    1
                                ? true
                                : false)),
                        _menuBarItem(
                            icon: 'user-square',
                            title: 'Trang cá nhân',
                            page: Routes.userInfo,
                            isAdmin: true),
                        // _menuBarItem(
                        //   icon: 'crown',
                        //   title: 'Gói hội viên',
                        //   page: Routes.ticket,
                        // ),
                        // _menuBarItem(
                        //   icon: 'ticket',
                        //   title: 'Ticket',
                        //   page: Routes.ticket,
                        // ),
                        _menuBarItem(
                          icon: 'message-square',
                          title: 'Chat hỗ trợ',
                          page: Routes.categoryCreate,
                        ),
                        // _menuBarItem(
                        //     icon: 'global',
                        //     title: 'Chọn ngôn ngữ',
                        //     page: Routes.languageList,
                        //     isLang: true
                        // ),
                        _menuBarItem(
                          icon: 'lock',
                          title: 'Cập nhật mật khẩu',
                          page: Routes.updatePassword,
                        ),
                        _menuBarItem(
                            icon: 'logout',
                            title: 'Đăng xuất',
                            page: '',
                            isLogin: true,
                            color: ColorApp.colorRed),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        endDrawer: SidebarFilter(),
        endDrawerEnableOpenDragGesture: false,
        body: PageView(
          physics: NeverScrollableScrollPhysics(),
          onPageChanged: homeController.animateToTab,
          controller: homeController.pageController,
          children: [
            const HomeScreen(),
            RankingViews(),
            const CategoryListViews(),
            const GView()
          ],
        ),
        bottomNavigationBar: BottomAppBar(
            shape: const CircularNotchedRectangle(),
            padding: EdgeInsets.zero,
            notchMargin: 10,
            elevation: 0.0,
            color: Colors.transparent,
            child: Container(
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Color.fromRGBO(139, 76, 252, 0.15),
                    offset: Offset(0, -2),
                    blurRadius: 20,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: Colors.transparent,
                      child: SvgPicture.asset(
                        'assets/images/bottom_navigation.svg',
                        width: double.infinity,
                        height: 95,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      width: 80,
                      margin: const EdgeInsets.only(top: 7),
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed(Routes.categoryCreate);
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              height: 58,
                              width: 58,
                              decoration: BoxDecoration(
                                  color: ColorApp.main,
                                  borderRadius: BorderRadius.circular(100)),
                              alignment: Alignment.center,
                              child: SvgPicture.asset(
                                'assets/icons/folder-add.svg',
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(top: 30),
                    child: Row(
                      children: [
                        _bottomAppBarItem(
                          context,
                          icon: 'home',
                          page: 0,
                          lable: 'Trang chủ',
                        ),
                        _bottomAppBarItem(
                          context,
                          icon: 'rank',
                          page: 1,
                          lable: 'Xếp hạng',
                        ),
                        const SizedBox(
                          width: 80,
                        ),
                        _bottomAppBarItem(
                          context,
                          icon: 'folder-favorite',
                          page: 2,
                          lable: 'Danh mục',
                        ),
                        _bottomAppBarItem(
                          context,
                          icon: 'dollar-circle',
                          page: 3,
                          lable: 'Ví',
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )),
      )),
    );
  }

  Widget _bottomAppBarItem(
    BuildContext context, {
    required icon,
    required page,
    required lable,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () => {
          homeController.goToTab(page),
          setState(() {
            homeController.currentPage.value = page;
          }),
          if(page == 0) {
            sliderController.initData(),
            homeController.onInit(),
            categoryFollowController.reloadAllData(),
            categoryListController.reloadAllData()
          }
        },
        child: Container(
            color: Colors.transparent,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(() => Container(
                      alignment: Alignment.center,
                      width: 24,
                      height: 24,
                      child: SvgPicture.asset(
                        homeController.currentPage.value == page
                            ? 'assets/icons/${icon}-light.svg'
                            : 'assets/icons/${icon}.svg',
                        color: homeController.currentPage.value == page
                            ? null
                            : ColorApp.iconColor,
                      ),
                    )),
                const SizedBox(
                  height: 4,
                ),
                Obx(() => Text(
                      lable,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: homeController.currentPage.value == page
                            ? ColorApp.main
                            : ColorApp.textIcon,
                      ),
                    )),
              ],
            )),
      ),
    );
  }

  Widget _menuBarItem(
      {required icon,
      required page,
      required title,
      Color color = ColorApp.textPrimary,
      bool isCccd = false,
      bool isLang = false,
      bool isLogin = false,
      bool isAdmin = false}) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          padding: EdgeInsets.zero,
          side: BorderSide.none,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0), // bo góc
          ),
        ).copyWith(
          shadowColor: WidgetStateProperty.all(Colors.transparent),
        ),
        onPressed: () async {
          if (isLogin) {
            homeController.handleLogout();
            loginGoogleController.logout();
          } else {
            if (isAdmin) {
              await userController
                  .handleGetUserDetail(userController.userRes.value.data!.id);
              Get.toNamed(page, arguments: {
                'isAdmin': true,
                'userId': userController.userRes.value.data!.id,
              });
            } else {
              Get.toNamed(page);
            }
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/${icon}.svg',
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.28,
                      color: color),
                )
              ],
            ),
            isCccd
                ? Container(
                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Color(0xFF7DC4FA),
                          Color(0xFF567DF6),
                          Color(0xFF7F56EF),
                        ],
                        stops: [0.0, 0.485, 1.0],
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/icons/verify.svg',
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'Đã xác minh',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: -0.2,
                              height: 1.66),
                        )
                      ],
                    ),
                  )
                : SizedBox(),
            isLang
                ? Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Image.asset(
                          'assets/images/vietnam.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 8),
                      SvgPicture.asset(
                        'assets/icons/arrow-next.svg',
                      )
                    ],
                  )
                : SizedBox()
          ],
        ));
  }
}
