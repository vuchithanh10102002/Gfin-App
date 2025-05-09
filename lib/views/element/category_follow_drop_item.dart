import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'dart:math' as math;

import '../widgets/button_primary.dart';
import 'category_follow_item.dart';
import 'countdown.dart';

class CategoryFollowDropItem extends StatefulWidget {
  // const CategoryItem({
  //   super.key,
  //   this.event,
  //   required this.title,
  //   this.size = double.infinity,
  //   this.background = ColorApp.main,
  //   this.vertical = 14,
  //   this.horizontal = 0,
  //   this.icon,
  //   this.radius = 10
  // });
  //
  // final void Function()? event;
  // final String title;
  // final double? size;
  // final Color background;
  // final double vertical;
  // final double horizontal;
  // final String? icon;
  // final double radius;

  @override
  _CategoryFollowDropItemState createState() => _CategoryFollowDropItemState();
}

class _CategoryFollowDropItemState extends State<CategoryFollowDropItem> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  bool isSwitched = false;
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;

  bool status = true;

  List<Widget> items = List.generate(8, (index) => CategoryFollowItem());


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

  @override
  Widget build(BuildContext context) {
    return
      Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Column(
          children: [
            Theme(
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
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8)
                        ),
                        child: Image.asset('assets/images/ava1.png'),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Market trends',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.32,
                              height: 1.44,
                            ),
                          ),
                          SizedBox(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text('489,234',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1,
                                        letterSpacing: -0.24,
                                        color: ColorApp.textGrey2
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  SvgPicture.asset(
                                    'assets/icons/following.svg',
                                  )
                                ],
                              ),
                              SizedBox(width: 16),
                              Text('18 mã',
                                style: TextStyle(
                                    fontSize: 12,
                                    height: 1,
                                    letterSpacing: -0.24,
                                    color: ColorApp.textGrey2
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  children: [
                    SizedBox(height: 16),
                    IntrinsicHeight(
                      child: Row(
                        children: [
                          Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.only(right: 20),
                                decoration: const BoxDecoration(
                                    border: Border(
                                        right: BorderSide(width: 1, color: ColorApp.borderColor5)
                                    )
                                ),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Tỷ lệ lãi/lỗ BQ ',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1,
                                          color: ColorApp.textGrey2,
                                          letterSpacing: -0.24
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text('17.3%',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1,
                                          fontWeight: FontWeight.w600,
                                          color: ColorApp.colorGreen,
                                          letterSpacing: -0.24
                                      ),
                                    ),
                                  ],
                                ),
                              )
                          ),
                          Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                decoration: const BoxDecoration(
                                    border: Border(
                                        right: BorderSide(width: 1, color: ColorApp.borderColor5)
                                    )
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Phí hàng tháng',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1,
                                          color: ColorApp.textGrey2,
                                          letterSpacing: -0.24
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        const Text('9',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            height: 1.43,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        SvgPicture.asset(
                                          'assets/icons/coin.svg',
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              )
                          ),
                          Expanded(
                              flex: 1,
                              child: Container(
                                padding: EdgeInsets.only(left: 20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Trạng thái',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1,
                                          color: ColorApp.textGrey2,
                                          letterSpacing: -0.24
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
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
                                      ],
                                    )
                                  ],
                                ),
                              )
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black.withOpacity(0.1),
                            width: 1,
                          ),
                        ),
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
                    SizedBox(height: 8),
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: itemCount,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.only(bottom: 12),
                          child: items[index],
                        );
                      },
                    ),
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
                  ]
              ),
            ),
          ],
        ),
      );
  }
}

