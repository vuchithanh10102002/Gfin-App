import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/category_user_item.dart';
import 'package:gfin/views/element/popup_notify.dart';
import 'dart:math' as math;
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../configs/configs.dart';
import '../../controllers/app_controllers/user_controller.dart';
import '../../controllers/ranking_controllers/search_controller.dart';
import '../../services/response/api_status.dart';
import '../element/category_follow_item.dart';
import '../element/category_item.dart';
import '../element/popup_report_user.dart';
import '../widgets/button_primary.dart';


class UserView extends StatefulWidget {
  @override
  _UserViewState createState() => _UserViewState();
}

class _UserViewState extends State<UserView>{
  UserController userController = Get.find<UserController>();
  TextEditingController searchController = TextEditingController();
  bool isAdmin = false;

  int _currentIndex = 0;
  int status = 1;
  bool isExpanded = false;
  bool needsExpansion = false;
  final GlobalKey _contentKey = GlobalKey();

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotify(),
    );
  }

  void _showPopupReport(int id) {
    showDialog(
      context: context,
      builder: (context) => PopupReportUser(id: id),
    );
  }

  List<Tab> buildTabs(int currentIndex) {
    return List.generate(userController.tabItems.length, (index) {
      final item = userController.tabItems[index];
      final bool hasIcon = item['icon'] != null;
      final bool hasTitle = item['title'] != null;

      if (index == 2 && isAdmin != true) return Tab(child: SizedBox.shrink());

      return
        Tab(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: hasIcon ? 16 : 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  hasIcon ? SvgPicture.asset(
                    item['icon'],
                    width: 16,
                    color: _currentIndex == index ? ColorApp.main : ColorApp.textGrey2,
                  ) : const SizedBox(),
                  hasIcon ? const SizedBox(width: 4) : const SizedBox(),
                  hasTitle ? Text(item['title'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.43,
                      color: _currentIndex == index ? ColorApp.main : ColorApp.textGrey2,
                    ),
                  ) : const SizedBox()
                ],
              ),
            )
        );
    });
  }

  List<Widget> buildTabViews() {
    return List.generate(userController.tabData.length, (index) {
      if (_currentIndex != index) return Container();
      if (index == 2 && isAdmin != true) return SizedBox.shrink();      
      
      if (_currentIndex == 0) {
        return Expanded(
          child: Column(
            children: [
              Container(
                height: 40,
                child: Stack(
                  children: [
                    TextField(
                      controller: searchController,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.43,
                          letterSpacing: -0.2
                      ),
                      onSubmitted: (String value) {
                        userController.handleSearchPortfolio(value, owner_id: userController.userDetail['id'].toString());
                      },
                      decoration: InputDecoration(
                        hintText: 'Tìm kiếm danh mục',
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.only(left: 40),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 12,
                      child: SvgPicture.asset(
                        'assets/icons/search.svg',
                      )
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Obx(
                  () {
                    if(userController.searchList.value.status == Status.loading) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: userController.tabData[0]?.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, userIndex) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: CategoryUserItem(item: userController.tabData[0]?[userIndex]),
                        );
                      },
                    );
                  }
                ),
              )
            ],
          ),
        );
      }

      // Giao diện mặc định cho các tab khác 
      return Obx(
          () => Expanded(
            child: ListView.builder(
              itemCount: userController.tabData[index]?.length,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 16),
              itemBuilder: (context, userIndex) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: CategoryUserItem(item: userController.tabData[index]?[userIndex]),
                );
              },
            ),
          )
      );
    });
  }

  void _checkContentHeight() {
    final RenderBox? renderBox = _contentKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final contentHeight = renderBox.size.height;
      setState(() {
        needsExpansion = contentHeight > 110;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    // Lấy arguments
    final args = Get.arguments as Map<String, dynamic>?;

    if (args != null) {
      isAdmin = args['isAdmin'] ?? false;
    }

    if (args?['userId'] != null) {
      userController.idUser.value = args?['userId'];

      userController.loadData();
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkContentHeight();
    });
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: ColorApp.textPrimary,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              scrolledUnderElevation: 0,
              centerTitle: true,
              backgroundColor: Colors.transparent,
              flexibleSpace: Container(
                padding: EdgeInsets.fromLTRB(0, 5, 16, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        if (Navigator.canPop(context)) {
                          Get.back();
                        } else {
                          Get.offAllNamed(Routes.splashScreen);
                        }
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/back-black.svg',
                      )
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => _showPopupReport(userController.userDetail['id'] ?? 0),
                          child: SvgPicture.asset(
                            'assets/icons/flag-2.svg',
                          ),
                        ),
                        SizedBox(width: 10),
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: '${Configs.baseUrl}/user-info?id=${userController.userDetail['id']}'));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Đã copy link chia sẻ!')),
                            );
                          },
                          child: SvgPicture.asset(
                            'assets/icons/share.svg',
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            body: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                    children: [
                                      Container(
                                        width: 80,
                                        height: 80,
                                        clipBehavior: Clip.hardEdge,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50)
                                        ),
                                        child: Obx(
                                            () => userController.userDetail['avatar'] != null &&
                                                userController.userDetail['avatar'].isNotEmpty
                                                ? Image.network(
                                              userController.userDetail['avatar'],
                                              width: 80,
                                              height: 80,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) => Image.asset(
                                                'assets/images/user.png',
                                                width: 80,
                                                height: 80,
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                                : Image.asset('assets/images/user.png', width: 80, height: 80)
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Obx(
                                              () => Text(
                                                userController.userDetail['fullname'] ?? '',
                                                style: const TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1,
                                                    color: Colors.white,
                                                    letterSpacing: 0.4
                                                ),
                                              )
                                            ),
                                            const SizedBox(height: 12),
                                            if(userController.userDetail['level'] != 0 && userController.userDetail['level'] != null)
                                              SvgPicture.asset(
                                                'assets/icons/Vip${userController.userDetail['level']}.svg',
                                                fit: BoxFit.cover,
                                              ),
                                          ],
                                        )
                                      )
                                    ],
                                  )
                              ),
                              isAdmin ? SizedBox(
                                height: 28,
                                width: 64,
                                child: ElevatedButton(
                                    onPressed: () {
                                      Get.toNamed(Routes.editUser);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: ColorApp.main,
                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/edit.svg',
                                        ),
                                        SizedBox(width: 6),
                                        const Text(
                                          'Sửa',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                            letterSpacing: -0.28
                                          ),
                                        )
                                      ],
                                    )
                                ),
                              ) : SizedBox()
                            ],
                          ),
                          SizedBox(height: 16),
                          IntrinsicHeight(
                            child: Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                      decoration: const BoxDecoration(
                                          color: Color.fromRGBO(255, 255, 255, 0.02),
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(12),
                                              bottomLeft: Radius.circular(12)
                                          )
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Lãi/lỗ DM',
                                            style: TextStyle(
                                                fontSize: 12,
                                                height: 1,
                                                color: ColorApp.textGrey2,
                                                letterSpacing: -0.24
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Obx(
                                              () => Container(
                                                height: 22,
                                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10),
                                                    color: (userController.userDetail['avg_profit_loss'] ?? 0) == 0 ? ColorApp.colorYellow : ((userController.userDetail['avg_profit_loss'] ?? 0) > 0 ? ColorApp.colorGreen : ColorApp.colorRed)
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    if((userController.userDetail['avg_profit_loss'] ?? 0) != 0)
                                                      SvgPicture.asset(
                                                        (userController.userDetail['avg_profit_loss'] ?? 0) > 0 ? 'assets/icons/up.svg' : 'assets/icons/down.svg',
                                                      )
                                                    ,
                                                    const SizedBox(width: 3),
                                                    Text(
                                                      userController.userDetail['avg_profit_loss_txt'] != null &&
                                                          userController.userDetail['avg_profit_loss_txt'] != ''
                                                          ? '${userController.userDetail['avg_profit_loss_txt']}' : '0.00%',
                                                      style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight: FontWeight.w500,
                                                          letterSpacing: 0.1,
                                                          color: Colors.white
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              )
                                          )
                                        ],
                                      ),
                                    )
                                ),
                                SizedBox(width: 1),
                                Expanded(
                                    flex: 1,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                      decoration: const BoxDecoration(
                                        color: Color.fromRGBO(255, 255, 255, 0.02),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Tổng followers',
                                            style: TextStyle(
                                                fontSize: 12,
                                                height: 1,
                                                color: ColorApp.textGrey2,
                                                letterSpacing: -0.24
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Obx(
                                            () => Text(
                                              '${userController.userDetail['total_followers'] ?? '0'}',
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  height: 1.43,
                                                  letterSpacing: -0.36,
                                                  color: Colors.white
                                              ),
                                            )
                                          )
                                        ],
                                      ),
                                    )
                                ),
                                SizedBox(width: 1),
                                Expanded(
                                    flex: 1,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                      decoration: const BoxDecoration(
                                          color: Color.fromRGBO(255, 255, 255, 0.02),
                                          borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(12),
                                              bottomRight: Radius.circular(12)
                                          )
                                      ),
                                      child:  Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Đang follow',
                                            style: const TextStyle(
                                                fontSize: 12,
                                                height: 1,
                                                color: ColorApp.textGrey2,
                                                letterSpacing: -0.24
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Obx(
                                              () => Text(
                                                '${userController.userDetail['total_followed'] ?? '0'}',
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.43,
                                                    letterSpacing: -0.36,
                                                    color: Colors.white
                                                ),
                                              )
                                          )
                                        ],
                                      ),
                                    )
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: needsExpansion ? (isExpanded ? null : 110) : null,
                            child: ClipRect(
                              child: Stack(
                                children: [
                                  SingleChildScrollView(
                                    physics: NeverScrollableScrollPhysics(),
                                    child: Column(
                                      key: _contentKey,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 16),
                                        const Text(
                                          'Giới thiệu bản thân: ',
                                          style: TextStyle(
                                              fontSize: 14,
                                              letterSpacing: -0.28,
                                              color: ColorApp.textGrey3
                                          ),
                                        ),
                                        Obx(
                                          () => Text(
                                            userController.userDetail['introduction'] ?? '',
                                            style: const TextStyle(
                                                fontSize: 14,
                                                letterSpacing: -0.28,
                                                color: Colors.white
                                            ),
                                          )
                                        ),

                                        if(userController.userDetail['investment_experience'] != '')
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 16),
                                              const Text(
                                                'Kinh nghiệm đầu tư: ',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    letterSpacing: -0.28,
                                                    color: ColorApp.textGrey3
                                                ),
                                              ),
                                              Obx(
                                                () => Text(
                                                  userController.userDetail['investment_experience'] ?? '',
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      letterSpacing: -0.28,
                                                      color: Colors.white
                                                  ),
                                                )
                                              )
                                            ],
                                          ),

                                        if(userController.userDetail['education_level'] != '')
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 16),
                                              const Text(
                                                'Trình độ học vấn: ',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    letterSpacing: -0.28,
                                                    color: ColorApp.textGrey3
                                                ),
                                              ),
                                              Obx(
                                                () => Text(
                                                  userController.userDetail['education_level'] ?? '',
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      letterSpacing: -0.28,
                                                      color: Colors.white
                                                  ),
                                                )
                                              )
                                            ],
                                          ),

                                        if(userController.userDetail['archievement'] != '')
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 16),
                                              const Text(
                                                'Trình độ học vấn: ',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    letterSpacing: -0.28,
                                                    color: ColorApp.textGrey3
                                                ),
                                              ),
                                              Obx(
                                                () => Text(
                                                  userController.userDetail['archievement'] ?? '',
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      letterSpacing: -0.28,
                                                      color: Colors.white
                                                  ),
                                                )
                                              ),
                                            ],
                                          )
                                      ],
                                    ),
                                  ),

                                  if (needsExpansion)
                                    Positioned(
                                    top: 0,
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: isExpanded ? SizedBox() : Container(
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Color.fromRGBO(16, 15, 17, 0),   // tương ứng rgba(16, 15, 17, 0)
                                            Color(0xFF100F11),              // tương ứng #100F11
                                          ],
                                          stops: [0.0, 1.0], // tương ứng phần trăm (0% và 100%)
                                        ),
                                      ),
                                    ) ,
                                  )
                                ],
                              ),
                            ),
                          ),
                          if (needsExpansion) ...[
                            SizedBox(height: 19),
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isExpanded = !isExpanded;
                                  });
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(isExpanded ? 'Thu gọn' : 'Mở rộng',
                                      style: const TextStyle(
                                          fontSize: 14,
                                          letterSpacing: -0.28,
                                          color: ColorApp.colorPurple
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Transform.rotate(
                                      angle: isExpanded ? math.pi : 0,
                                      child: SvgPicture.asset(
                                        'assets/icons/arrow-down-4.svg',
                                      ),
                                    ),
                                  ],
                                )
                            ),
                          ],
                          SizedBox(height: 16)
                        ],
                      ),
                    ),

                    Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          DefaultTabController(
                            length: userController.tabItems.length,
                            child: TabBar(
                                tabAlignment: TabAlignment.start,
                                onTap: (index) {
                                  userController.tabData[0]?.value = [];
                                  setState(() {
                                    _currentIndex = index;
                                  });
                                },
                                padding: EdgeInsets.zero,
                                labelPadding: EdgeInsets.zero,
                                labelColor: ColorApp.main,
                                indicator: const UnderlineTabIndicator(
                                  borderSide: BorderSide(color: ColorApp.main, width: 2),
                                  // insets: EdgeInsets.symmetric(horizontal: 16.0),
                                ),
                                isScrollable: true,
                                indicatorWeight: 2.0,
                                tabs: buildTabs(_currentIndex)
                            )
                          ),
                          Container(
                            height: 30,
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Obx(
                                    () => GestureDetector(
                                      onTap: () {
                                        userController.checkRating.value = false;
                                        userController.checkProfit.value = false;

                                        if(userController.checkFollow.value) {
                                          if(userController.sort.value == 'follower-desc') {
                                            userController.sort.value = 'follower-asc';
                                          } else if(userController.sort.value == 'follower-asc') {
                                            userController.sort.value = 'follower-desc';
                                          }
                                        } else {
                                          userController.sort.value = 'follower-desc';
                                        }

                                        userController.checkFollow.value = true;
                                        userController.loadData();
                                      },
                                      child: Row(
                                        children: [
                                          Text(
                                            'No. followers',
                                            style: TextStyle(
                                                fontSize: 12,
                                                height: 1.16,
                                                fontWeight: FontWeight.w500,
                                                color: userController.checkFollow.value ? ColorApp.main : ColorApp.textGrey2),
                                          ),
                                          SizedBox(width: 4),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/fillter-top.svg',
                                                color: userController.sort.value == 'follower-asc' ? ColorApp.main : ColorApp.textGrey2,
                                              ),
                                              SizedBox(height: 2),
                                              SvgPicture.asset(
                                                'assets/icons/fillter-bottom.svg',
                                                color: userController.sort.value == 'follower-desc' ? ColorApp.main : ColorApp.textGrey2,
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    )
                                ),
                                Obx(
                                        () => GestureDetector(
                                      onTap: () {
                                        userController.checkFollow.value = false;
                                        userController.checkProfit.value = false;

                                        if(userController.checkRating.value) {
                                          if(userController.sort.value == 'rating-desc') {
                                            userController.sort.value = 'rating-asc';
                                          } else if(userController.sort.value == 'rating-asc') {
                                            userController.sort.value = 'rating-desc';
                                          }
                                        } else {
                                          userController.sort.value = 'rating-desc';
                                        }

                                        userController.checkRating.value = true;
                                        userController.loadData();
                                      },
                                      child: Row(
                                        children: [
                                          Text(
                                            'Rating',
                                            style: TextStyle(
                                                fontSize: 12,
                                                height: 1.16,
                                                fontWeight: FontWeight.w500,
                                                color: userController.checkRating.value ? ColorApp.main : ColorApp.textGrey2),
                                          ),
                                          SizedBox(width: 4),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/fillter-top.svg',
                                                color: userController.sort.value == 'rating-asc' ? ColorApp.main : ColorApp.textGrey2,
                                              ),
                                              SizedBox(height: 2),
                                              SvgPicture.asset(
                                                'assets/icons/fillter-bottom.svg',
                                                color: userController.sort.value == 'rating-desc' ? ColorApp.main : ColorApp.textGrey2,
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    )
                                ),
                                Obx(
                                        () => GestureDetector(
                                      onTap: () {
                                        userController.checkFollow.value = false;
                                        userController.checkRating.value = false;

                                        if(userController.checkProfit.value) {
                                          if(userController.sort.value == 'profit-desc') {
                                            userController.sort.value = 'profit-asc';
                                          } else if(userController.sort.value == 'profit-asc') {
                                            userController.sort.value = 'profit-desc';
                                          }
                                        } else {
                                          userController.sort.value = 'profit-desc';
                                        }

                                        userController.checkProfit.value = true;
                                        userController.loadData();
                                      },
                                      child: Row(
                                        children: [
                                          Text(
                                            '% lợi nhuận',
                                            style: TextStyle(
                                                fontSize: 12,
                                                height: 1.16,
                                                fontWeight: FontWeight.w500,
                                                color: userController.checkProfit.value ? ColorApp.main : ColorApp.textGrey2),
                                          ),
                                          SizedBox(width: 4),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/fillter-top.svg',
                                                color: userController.sort.value == 'profit-asc' ? ColorApp.main : ColorApp.textGrey2,
                                              ),
                                              SizedBox(height: 2),
                                              SvgPicture.asset(
                                                'assets/icons/fillter-bottom.svg',
                                                color: userController.sort.value == 'profit-desc' ? ColorApp.main : ColorApp.textGrey2,
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    )
                                )
                              ],
                            ),
                          ),
                          Container(
                            width: double.infinity,
                              padding: EdgeInsets.all(16),
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  transform: GradientRotation(2.892), // 165.65 độ = ~2.892 radian
                                  colors: [
                                    Color(0xFFE7F4EF),
                                    Color(0xFFDBDEF8),
                                    Color(0xFFFBFBFC),
                                  ],
                                  stops: [0.1218, 0.5221, 0.9734],
                                ),
                              ),
                              child: SizedBox(
                                height: 450,
                                child: Column(
                                  children: buildTabViews(),
                                )
                              )
                          ),
                        ],
                      ),
                    )
                  ],
                ),
            )
        )
    );
  }
}

