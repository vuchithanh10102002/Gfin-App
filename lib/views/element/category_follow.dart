import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/category_drag_item.dart';
import 'package:gfin/views/element/popup_category.dart';
import 'dart:math' as math;

import '../widgets/button_primary.dart';
import 'category_follow_item.dart';
import 'category_item.dart';
import 'countdown.dart';


class CategoryFollow extends StatefulWidget {
  @override
  _CategoryFollowState createState() => _CategoryFollowState();
}

class _CategoryFollowState extends State<CategoryFollow> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;

  List<Widget> items = List.generate(8, (index) => CategoryFollowItem());
  List<Widget> category_items_2 = List.generate(3, (index) => CategoryItem());

  List<Widget> category_items = List.generate(4, (index) => CategoryDragItem(drag: true,));

  final List<String> tabTitles = [
    'Potential Stocks',
    'Emerging Tech Stocks',
    'New Listings',
    'Favorites',
  ];

  List<Tab> buildTabs(int currentIndex) {
    return List.generate(tabTitles.length, (index) {
      return
        Tab(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/icons/pin.svg',
                  color: _currentIndex == index ? ColorApp.main : ColorApp.textGrey2,
                  width: 14,
                  height: 14,
                ),
                const SizedBox(width: 4),
                Text(tabTitles[index],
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
    return List.generate(tabTitles.length, (index) {
      return Visibility(
        visible: _currentIndex == index,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.black.withOpacity(0.1),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Image.asset('assets/images/ava1.png'),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Hoàng Trọng Nam',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.24,
                                height: 1
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: 20,
                                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                decoration: BoxDecoration(
                                    color: ColorApp.colorRed,
                                    borderRadius: BorderRadius.circular(16)
                                ),
                                child: const Text('ĐÃ CHỐT',
                                  style: TextStyle(
                                      fontSize: 10,
                                      letterSpacing: 0.4,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      height: 1.2
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    color: ColorApp.backgroundGrey3,
                                    borderRadius: BorderRadius.circular(2)
                                ),
                                child: RichText(
                                  text: const TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '+17%',
                                        style: TextStyle(
                                            color: ColorApp.textGreen,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            height: 1,
                                            letterSpacing: 0.2
                                        ),
                                      ),
                                      TextSpan(
                                        text: '/7d',
                                        style: TextStyle(
                                            color: ColorApp.textGrey2,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            height: 1,
                                            letterSpacing: 0.2
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      backgroundColor: ColorApp.backgroundPurple,
                      padding: const EdgeInsets.all(12),
                      minimumSize: const Size(71, 34),
                    ),
                    onPressed: () {},
                    child: const Text('Chi tiết',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.24,
                          height: 1,
                          color: ColorApp.textGrey2
                      ),
                    )
                  )
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      child: const Text(
                        'Mã CP',
                        style: TextStyle(
                            fontSize: 12,
                            height: 1
                        ),
                      )
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Giá hiện tại',
                      style: TextStyle(
                          fontSize: 12,
                          height: 1
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
                RichText(
                  textAlign: TextAlign.right,
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: '%Tăng',
                        style: TextStyle(
                          color: ColorApp.textGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                      TextSpan(
                        text: '/',
                        style: TextStyle(
                          color: ColorApp.textGrey2,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                      TextSpan(
                        text: 'Giảm',
                        style: TextStyle(
                          color: ColorApp.colorRed,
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
            ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: itemCount,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.only(bottom: 16),
                  child: items[index],
                );
              },
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: TextButton(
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
                SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: ButtonPrimary(
                    event: () {},
                    title: 'Đặt lệnh nhanh',
                    height: 40,
                  )
                )
              ],
            )
          ],
        )
      );
    });
  }

  void _showReorderPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupCategory(
        initialItems: category_items,
        onSave: (newList) {
          setState(() {
            category_items = newList;
          });
        },
      ),
    );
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
                'Danh mục theo dõi'.toUpperCase(),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.3
                ),
              ),
              SizedBox(
                height: 24,
                width: 24,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: _showReorderPopup,
                  icon: SvgPicture.asset(
                    'assets/icons/pin.svg',
                    color: ColorApp.textGrey3,
                  )
                ),
              )
            ],
          ),
          SizedBox(height: 16),
          Visibility(
            visible: true,
            child: Column(
              children: [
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
            )
          ),
          Visibility(
              visible: false,
              child: Column(
                children: [
                  Image.asset('assets/images/followers.png'),
                  const SizedBox(height: 12),
                  const Text('Bạn chưa theo dõi danh mục nào',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1.5
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Xem thử các gợi ý dưới đây hoặc xem thêm tại danh sách danh mục nhiều lãi nhất.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: -0.28,
                      color: ColorApp.textGrey3
                    ),
                  ),
                  const SizedBox(height: 12),
                  ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: 3,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.only(bottom: 12),
                        child: category_items_2[index],
                      );
                    },
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        side: const BorderSide(
                          color: ColorApp.main,
                          width: 2,
                        ),
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),

                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Tìm danh mục',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: ColorApp.main
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              )
          )

        ],
      ),
    );
  }
}


