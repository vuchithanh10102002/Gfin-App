import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/category_views/tabs_list/category_created_list.dart';
import 'package:gfin/views/category_views/tabs_list/category_follow_list.dart';
import 'package:gfin/views/element/category_follow_drop_item.dart';
import 'package:gfin/views/element/category_ranking.dart';
import 'package:get/get.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'dart:math' as math;

import '../../app/routes.dart';
import '../../services/response/api_status.dart';
import '../../utils/colorApp.dart';
import '../element/category_item.dart';
import '../../controllers/home_controllers/category_views/portfolio_create_controller.dart';

class CategoryListViews extends StatefulWidget {
  const CategoryListViews({super.key});

  @override
  _CategoryListViewsState createState() => _CategoryListViewsState();
}

class _CategoryListViewsState extends State<CategoryListViews>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final PortfolioCreateController portfolioCreateController = Get.put(PortfolioCreateController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: true,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'QUẢN LÝ DANH MỤC',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            height: 1.6),
                      ),
                      SizedBox(height: 20),
                      //Search
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                              flex: 1,
                              child: Stack(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // Get.toNamed(Routes.search);
                                    },
                                    child: SizedBox(
                                      height: 40,
                                      child: Container(
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                        alignment: Alignment.centerLeft,
                                        padding:
                                            const EdgeInsets.only(left: 40),
                                        child: const Text(
                                          'Tìm kiếm',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            height: 1.43,
                                            color: ColorApp.textGrey3,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                      top: 10,
                                      left: 12,
                                      child: SvgPicture.asset(
                                        'assets/icons/search.svg',
                                      ))
                                ],
                              )),
                          SizedBox(width: 12),
                          SizedBox(
                            height: 40,
                            child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  backgroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                ),
                                onPressed: () {
                                  Scaffold.of(context).openEndDrawer();
                                },
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/setting-4.svg',
                                    ),
                                    SizedBox(width: 4),
                                    const Text(
                                      'Bộ lọc',
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          letterSpacing: -0.2,
                                          color: ColorApp.textPrimary),
                                    )
                                  ],
                                )),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      //Tab list
                      DefaultTabController(
                        length: 2,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TabBar(
                              onTap: (index) {
                                setState(() {
                                  _currentIndex = index;
                                });
                              },
                              padding: EdgeInsets.zero,
                              labelPadding: EdgeInsets.zero,
                              isScrollable: false,
                              indicatorColor: ColorApp.main,
                              labelColor: ColorApp.main,
                              dividerColor: Colors.transparent,
                              unselectedLabelColor: ColorApp.textGrey3,
                              indicatorSize: TabBarIndicatorSize.tab,
                              tabs: const [
                                Tab(
                                  child: Text(
                                    'Danh mục đã tạo',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                                Tab(
                                  child: Text(
                                    'Danh mục theo dõi',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Column(
                        children: [
                          //tab Danh mục đã tạo
                          Visibility(
                            visible: _currentIndex == 0,
                            child: Obx(() {
                              final hasCategories = portfolioCreateController
                                  .currentTabData.isNotEmpty;
                              return Obx(
                                  () {
                                    if(portfolioCreateController.currentTabApiResponse.status == Status.loading) {
                                      return const SizedBox(
                                        height: 200,
                                        child: Center(
                                          child: CircularProgressIndicator(color: ColorApp.main),
                                        ),
                                      );
                                    }

                                    return Column(
                                      children: [
                                        //Khi chưa có danh mục
                                        Visibility(
                                            visible: !hasCategories,
                                            child: DottedBorder(
                                                color: ColorApp.main,
                                                strokeWidth: 1.5,
                                                dashPattern: [4, 4],
                                                borderType: BorderType.RRect,
                                                radius: Radius.circular(12),
                                                child: Container(
                                                  padding: EdgeInsets.all(16),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                    children: [
                                                      Image.asset(
                                                          'assets/images/stock-market-2.png'),
                                                      SizedBox(height: 8),
                                                      const Text(
                                                        'Bạn chưa có danh mục nào',
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.w600,
                                                            height: 1.5),
                                                      ),
                                                      SizedBox(height: 8),
                                                      const Text(
                                                        'G-Finance AI sẽ giúp bạn phân tích, định giá và đánh giá rủi ro của danh mục dễ dàng và trực quan.',
                                                        textAlign: TextAlign.center,
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            letterSpacing: -0.42,
                                                            color: ColorApp.textGrey3,
                                                            height: 1.43),
                                                      ),
                                                      SizedBox(height: 16),
                                                      ButtonPrimary(
                                                        title: 'Tạo danh mục',
                                                        icon:
                                                        'assets/icons/plus-2.svg',
                                                        size: 156,
                                                        event: () {
                                                          Get.toNamed(
                                                              Routes.categoryCreate);
                                                        },
                                                        height: 44,
                                                      )
                                                    ],
                                                  ),
                                                ))),
                                        //Khi có danh mục
                                        Visibility(
                                            visible: hasCategories,
                                            child: const CategoryCreatedList())
                                      ],
                                    );
                                  }
                              );
                            }),
                          ),
                          //tab Danh mục theo dõi
                          Visibility(
                              visible: _currentIndex == 1,
                              child: CategoryFollowList()),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
