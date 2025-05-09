import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'dart:math' as math;

import '../widgets/button_primary.dart';
import 'category_item.dart';


class CategoryList extends StatefulWidget {
  @override
  _CategoryListState createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool isExpanded = false;

  int get itemCount => isExpanded ? 8 : 4;
  int status = 1;

  List<Widget> items = List.generate(8, (index) => CategoryItem());

  final List<Map<String, dynamic>> tabItems = [
    {
      'title': 'Thịnh hành',
    },
    {
      'title': 'Mới nhất',
    },
    {
      'title': 'AI gợi ý',
      'icon': 'assets/icons/ai-icon.svg'
    },
    {
      'title': 'Tất cả',
    },
  ];

  List<Tab> buildTabs(int currentIndex) {
    return List.generate(tabItems.length, (index) {
      final item = tabItems[index];
      final bool hasIcon = item['icon'] != null;

      return
        Tab(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                hasIcon ? SvgPicture.asset(
                  item['icon'],
                ) : const SizedBox(),
                hasIcon ? const SizedBox(width: 4) : const SizedBox(),
                Text(item['title'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.43,
                    color: _currentIndex == index ? ColorApp.main : ColorApp.textGrey2,
                  ),
                )
              ],
            ),
          )
        );
    });
  }

  List<Widget> buildTabViews() {
    return List.generate(tabItems.length, (index) {
      return Visibility(
        visible: _currentIndex == index,
        child:
        Column(
          children: [
            ListView.builder(
              itemCount: itemCount,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final isLast = index == items.length - 1;

                return Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                  ),
                  child: items[index]
                );
              },
            ),
            SizedBox(
              height: 24,
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: TextButton(
                      style: TextButton.styleFrom(
                          padding: EdgeInsets.zero
                      ),
                      onPressed: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(isExpanded ? 'Rút gọn' : 'Xem thêm',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                height: 1,
                                letterSpacing: -0.28
                            ),
                          ),
                          SizedBox(width: 4),
                          Transform.rotate(
                            angle: isExpanded ? math.pi : 0,
                            child: SvgPicture.asset(
                              'assets/icons/arrow-down-2.svg',
                            ),
                          ),
                        ],
                      )
                    )
                  ),
                ],
              ),
            )

          ],
        )
      );
    });
  }



  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Danh sách danh mục'.toUpperCase(),
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.3
                ),
              )
            ],
          ),
          SizedBox(height: 16),
          DefaultTabController(
              length: 4,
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
          SizedBox(height: 16),
          AnimatedSize(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: Column(
                children: buildTabViews(),
              )
          ),
        ],
      ),
    );
  }
}

