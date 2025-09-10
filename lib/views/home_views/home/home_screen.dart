import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/views/home_views/home/home_index.dart';

import '../../../app/routes.dart';
import '../../../controllers/home_controllers/category_controllers/category_follow_controller.dart';
import '../../../controllers/home_controllers/category_controllers/category_list_controller.dart';
import '../../../controllers/home_controllers/home_controller.dart';
import '../../../controllers/home_controllers/slider_controller.dart';
import '../../../utils/colorApp.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final SliderController sliderController = Get.put(SliderController());
  HomeController homeController = Get.put(HomeController());
  final CategoryFollowController categoryFollowController = Get.put(CategoryFollowController());
  final CategoryListController categoryListController = Get.put(CategoryListController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          flexibleSpace: Container(
            padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 36),
                  child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/menu.svg',
                      )
                  ),
                ),
                Expanded(
                  child: DefaultTabController(
                    length: 1,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.white,
                              width: 4,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          height: 38,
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
                              color: ColorApp.main,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            indicatorColor: Colors.transparent,
                            labelColor: Colors.white,
                            dividerColor: Colors.transparent,
                            unselectedLabelColor: ColorApp.textSecond,
                            indicatorSize: TabBarIndicatorSize.tab,
                            tabs: [
                              Tab(
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width / 2,
                                  height: 30,
                                  child: const Center(
                                      child: Text('Cổ phiếu',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: -0.2,
                                        ),
                                      )
                                  ),
                                ),
                              ),
                              // Tab(
                              //   child: SizedBox(
                              //     width: MediaQuery.of(context).size.width / 2,
                              //     height: 30,
                              //     child: const Center(
                              //         child: Text('Crypto',
                              //           textAlign: TextAlign.center,
                              //           style: TextStyle(
                              //             fontSize: 14,
                              //             fontWeight: FontWeight.w500,
                              //             letterSpacing: -0.2,
                              //           ),
                              //         )
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 36),
                  child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        Get.toNamed(Routes.notify);
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/bell.svg',
                      )
                  ),
                ),
              ],
            ),
          ),
        ),
        body: RefreshIndicator(
            onRefresh: () async {
              sliderController.initData();
              homeController.onInit();
              categoryFollowController.reloadAllData();
              categoryListController.reloadAllData();
            },
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    Visibility(
                      visible: _currentIndex == 0,
                      child: HomeIndex(),
                    ),
                  ],
                ),
              ),
            )
        ),
      )
    );
  }
}

