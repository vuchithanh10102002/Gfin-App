import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'dart:math' as math;

import '../widgets/button_primary.dart';
import 'category_item.dart';


class CategoryRanking extends StatefulWidget {
  @override
  _CategoryRankingState createState() => _CategoryRankingState();
}

class _CategoryRankingState extends State<CategoryRanking> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool isExpanded = true;

  int get itemCount => 20;
  int status = 1;

  List<Widget> items = List.generate(20, (index) => CategoryItem());

  final List<Map<String, dynamic>> tabItems = [
    {
      'icon': 'assets/icons/pin.svg'
    },
    {
      'title': 'Hot',
    },
    {
      'title': 'Mới nhất'
    },
    {
      'title': 'Bất động sản',
    },
    {
      'title': 'Ngân hàng',
    },
  ];

  List<Tab> buildTabs(int currentIndex) {
    return List.generate(tabItems.length, (index) {
      final item = tabItems[index];
      final bool hasIcon = item['icon'] != null;
      final bool hasTitle = item['title'] != null;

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
    return List.generate(tabItems.length, (index) {
      return _currentIndex == index
          ? Expanded(
          child: ListView.builder(
            itemCount: 20,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 16),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: CategoryItem(),
              );
            },
          )
      )
          : Container();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
      ),
      height: MediaQuery.of(context).size.height * 0.74,
      child: Column(
        children: [
          DefaultTabController(
            length: tabItems.length,
            child: TabBar(
                tabAlignment: TabAlignment.start,
                onTap: (index) {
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
          // Container(
          //   width: double.infinity,
          //   padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          //   decoration: const BoxDecoration(
          //     color: ColorApp.main,
          //     borderRadius: BorderRadius.only(
          //       topLeft: Radius.circular(12),
          //       topRight: Radius.circular(12),
          //     ),
          //   ),
          //   child: const Text(
          //     '12.4560 Danh mục',
          //     style: TextStyle(
          //       fontSize: 18,
          //       height: 1.3,
          //       fontWeight: FontWeight.w600,
          //       color: Colors.white
          //     ),
          //   ),
          // ),
          SizedBox(height: 2),
          Container(
            height: 30,
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  child: Row(
                    children: [
                      Text('No. followers',
                        style: TextStyle(
                            fontSize: 12,
                            height: 1.16,
                            fontWeight: FontWeight.w500,
                            color: ColorApp.textGrey2
                        ),
                      ),
                      SizedBox(width: 4),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/fillter-top.svg',
                            color: ColorApp.textGrey2,
                          ),
                          SizedBox(height: 2),
                          SvgPicture.asset(
                            'assets/icons/fillter-bottom.svg',
                            color: ColorApp.main,
                          )
                        ],
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  child: Row(
                    children: [
                      Text('Rating',
                        style: TextStyle(
                            fontSize: 12,
                            height: 1.16,
                            fontWeight: FontWeight.w500,
                            color: ColorApp.textGrey2
                        ),
                      ),
                      SizedBox(width: 4),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/fillter-top.svg',
                            color: ColorApp.textGrey2,
                          ),
                          SizedBox(height: 2),
                          SvgPicture.asset(
                            'assets/icons/fillter-bottom.svg',
                            color: ColorApp.main,
                          )
                        ],
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  child: Row(
                    children: [
                      Text('% lợi nhuận',
                        style: TextStyle(
                            fontSize: 12,
                            height: 1.16,
                            fontWeight: FontWeight.w500,
                            color: ColorApp.textGrey2
                        ),
                      ),
                      SizedBox(width: 4),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/fillter-top.svg',
                            color: ColorApp.textGrey2,
                          ),
                          SizedBox(height: 2),
                          SvgPicture.asset(
                            'assets/icons/fillter-bottom.svg',
                            color: ColorApp.main,
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 10),
          // Container(
          //   padding: EdgeInsets.symmetric(horizontal: 16),
          //   height: MediaQuery.of(context).size.height * 0.62,
          //   child: ListView.builder(
          //     itemCount: 20,
          //     physics: const BouncingScrollPhysics(),
          //     padding: const EdgeInsets.only(bottom: 16),
          //     itemBuilder: (context, index) {
          //       return Padding(
          //         padding: const EdgeInsets.only(bottom: 16),
          //         child: CategoryItem(),
          //       );
          //     },
          //   ),
          // )
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            height: MediaQuery.of(context).size.height * 0.62,
            child: Column(
              children: buildTabViews(),
            ),
          )
        ],
      ),
    );
  }
}

