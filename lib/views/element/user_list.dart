import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/user_item.dart';
import 'dart:math' as math;

import '../widgets/button_primary.dart';
import 'category_item.dart';


class UserList extends StatefulWidget {
  @override
  _UserListState createState() => _UserListState();
}

class _UserListState extends State<UserList> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool isExpanded = false;

  int get itemCount => isExpanded ? 8 : 4;
  int status = 1;

  List<Widget> items = List.generate(8, (index) => UserItem());

  final List<Map<String, dynamic>> tabItems = [
    {
      'title': 'Phổ biến',
    },
    {
      'title': 'Tăng mạnh',
    },
    {
      'title': 'Nhân tố mới',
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 66,
                      child: const Text(
                        'Top',
                        style: TextStyle(
                            fontSize: 12,
                            height: 1
                        ),
                      )
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Chuyên gia',
                      style: TextStyle(
                          fontSize: 12,
                          height: 1
                      ),
                    ),
                  ],
                ),
                RichText(
                  textAlign: TextAlign.right,
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'Lãi/lỗ DM',
                        style: TextStyle(
                          color: ColorApp.textGrey2,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 16),
            ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: itemCount,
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
                'Xếp hạng chuyên gia'.toUpperCase(),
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
            length: 3,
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

