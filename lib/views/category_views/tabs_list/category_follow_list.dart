import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';

import '../../../utils/colorApp.dart';
import '../../element/category_follow_drop_item.dart';
import '../../element/category_item.dart';

class CategoryFollowList extends StatefulWidget {
  const CategoryFollowList({super.key});

  @override
  _CategoryFollowListState createState() => _CategoryFollowListState();
}

class _CategoryFollowListState extends State<CategoryFollowList>  with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  int _currentIndex = 0;
  int _currentIndex2 = 0;

  List<Widget> category_items = List.generate(5, (index) => CategoryFollowDropItem());

  final List<Map<String, dynamic>> tabItems = [
    {
      'icon': 'assets/icons/pin.svg'
    },
    {
      'title': 'Tất cả',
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


  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _iconTurns = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }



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
                    color: _currentIndex2 == index ? ColorApp.main : ColorApp.textGrey2,
                  ) : const SizedBox(),
                  hasIcon ? const SizedBox(width: 4) : const SizedBox(),
                  hasTitle ? Text(item['title'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.43,
                      color: _currentIndex2 == index ? ColorApp.main : ColorApp.textGrey2,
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
      return _currentIndex2 == index
          ? ListView.builder(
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
          : Container();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          height: 36,
          child: DefaultTabController(
              length: tabItems.length,
              child: TabBar(
                  tabAlignment: TabAlignment.start,
                  onTap: (index) {
                    setState(() {
                      _currentIndex2 = index;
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
                  tabs: buildTabs(_currentIndex2)
              )
          ),
        ),
        const SizedBox(height: 2),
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
        const SizedBox(height: 4),
        ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: category_items.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.only(bottom: 8),
              child: category_items[index],
            );
          },
        ),
        const SizedBox(height: 80),
      ],
    );
  }
}


