import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/element/category_created_item.dart';
import 'package:gfin/views/widgets/button_primary.dart';

import '../../../utils/colorApp.dart';
import '../../element/category_follow_drop_item.dart';
import '../../element/category_item.dart';

class CategoryCreatedList extends StatefulWidget {
  const CategoryCreatedList({super.key});

  @override
  _CategoryCreatedListState createState() => _CategoryCreatedListState();
}

class _CategoryCreatedListState extends State<CategoryCreatedList>  with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  int _currentIndex = 0;
  int _currentIndex2 = 0;

  List<Widget> category_items = List.generate(5, (index) => CategoryCreatedItem());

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
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              dividerColor: Colors.transparent,
              listTileTheme: const ListTileThemeData(
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 0,
                minLeadingWidth: 0,
                minVerticalPadding: 0,
                minTileHeight: 40,
                dense: true,
              ),
            ),
            child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: EdgeInsets.zero,
                collapsedBackgroundColor: Colors.transparent,
                backgroundColor: Colors.transparent,
                onExpansionChanged: (expanded) {
                  expanded ? _controller.forward() : _controller.reverse();
                },
                trailing: RotationTransition(
                  turns: _iconTurns,
                  child: SvgPicture.asset('assets/icons/arrow-down-2.svg', width: 24),
                ),
                title: Row(
                  children: [
                    SvgPicture.asset('assets/icons/chart.svg'),
                    SizedBox(width: 8),
                    Text(
                      'Hiệu suất danh mục'.toUpperCase(),
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          height: 1.3
                      ),
                    )
                  ],
                ),
                children: [
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1.5, color: ColorApp.colorPurple)
                    ),
                    child: IntrinsicHeight(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                        'Tổng số followers',
                                        style: TextStyle(
                                            fontSize: 12,
                                            letterSpacing: -0.24,
                                            color: ColorApp.textGrey2
                                        )
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                        '169,589',
                                        style: TextStyle(
                                            fontSize: 12,
                                            letterSpacing: -0.24,
                                            fontWeight: FontWeight.w600
                                        )
                                    ),
                                  ],
                                )
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 1,
                              height: double.infinity,
                              color: ColorApp.borderColor5,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    const Text(
                                        'Lãi/lỗ bình quân',
                                        style: TextStyle(
                                            fontSize: 12,
                                            letterSpacing: -0.24,
                                            color: ColorApp.textGrey2
                                        )
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/arrow-up.svg',
                                          width: 12,
                                        ),
                                        const SizedBox(width: 2),
                                        const Text(
                                          '49.0%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: ColorApp.textGreen,
                                              letterSpacing: -0.28,
                                              height: 1.43
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                )
                            ),
                          ],
                        )
                    ),
                  ),
                  SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Danh mục',
                        style: TextStyle(
                            fontSize: 12,
                            color: ColorApp.textGrey2
                        ),
                      ),
                      Text(
                        'Người theo dõi',
                        style: TextStyle(
                            fontSize: 12,
                            color: ColorApp.textGrey2
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 8),
                  ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: 4,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Kèo VIP 2025',
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.28
                                  ),
                                ),
                                RichText(
                                  textAlign: TextAlign.right,
                                  text: const TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '% Lãi BQ: ',
                                        style: TextStyle(
                                            color: ColorApp.textGrey2,
                                            fontSize: 14,
                                            letterSpacing: -0.28,
                                            height: 1.43
                                        ),
                                      ),
                                      TextSpan(
                                        text: '12%',
                                        style: TextStyle(
                                            color: ColorApp.textGreen,
                                            fontSize: 14,
                                            letterSpacing: -0.28,
                                            height: 1.43
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('1256',
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -0.28
                                  ),
                                ),
                                Text(
                                  '+100/7d',
                                  style: TextStyle(
                                      color: ColorApp.textGrey2,
                                      fontSize: 14,
                                      letterSpacing: -0.28,
                                      height: 1.43
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ]
            ),
          ),
        ),
        SizedBox(height: 20),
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


