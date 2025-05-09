import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/popup_detail_category.dart';
import 'package:gfin/views/element/popup_edit_category.dart';
import 'package:gfin/views/element/popup_error.dart';
import 'package:gfin/views/element/popup_recommend.dart';
import 'dart:math' as math;

import 'countdown.dart';

class CategoryFollowItem extends StatefulWidget {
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
  _CategoryFollowItemState createState() => _CategoryFollowItemState();
}

class _CategoryFollowItemState extends State<CategoryFollowItem> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  bool isSwitched = false;

  bool status = false;


  void _showPopupRecommend() {
    showDialog(
      context: context,
      builder: (context) => PopupRecommend(initialValue: true,),
    );
  }

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupDetailCategory(event: _showPopupRecommend,),
    );
  }

  void _showEditCategory() {
    showDialog(
      context: context,
      builder: (context) => PopupEditCategory(),
    );
  }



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
    return status ?
        Opacity(
          opacity: 0.1,
          child: Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: ColorApp.textGrey2
            ),
          ),
        )
        :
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
            child: SvgPicture.asset('assets/icons/expand_title.svg'),
          ),
          title: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _showPopup,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                            width: 60,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('MBB',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      height: 1,
                                      letterSpacing: 1.44
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                      color: ColorApp.backgroundGrey3
                                  ),
                                  child: const Text('HOSE',
                                    style: TextStyle(
                                        fontSize: 8,
                                        height: 1,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.16,
                                        color: ColorApp.textGrey3
                                    ),
                                  ),
                                )
                              ],
                            )
                        ),
                        SizedBox(width: 12),
                        Text(
                          '22.6',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.28,
                          ),
                        ),
                        SizedBox(width: 12)
                      ],
                    )
                ),
                Transform.translate(
                  offset: Offset(5, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/icons/ticket-tick.svg'),
                      SizedBox(width: 4),
                      Container(
                        height: 22,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                            color: ColorApp.colorGreen,
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: const Text(
                          '+0.52%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.28,
                              color: Colors.white
                          ),
                        ),
                      )
                    ],
                  )
                  ,
                )
              ],
            ),
          ),
          children: [
            Stack(
              children: [
                isSwitched ? IntrinsicHeight(
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: ColorApp.backgroundGrey4,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(bottom: 12),
                          decoration: const BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(color: ColorApp.borderColor4, width: 1)
                              )
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Mùa giải tháng 3',
                                style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -0.2,
                                    height: 1,
                                    color: ColorApp.textGrey3
                                ),
                              ),
                              SizedBox(height: 8),
                              Text('24.03 - 30.03',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -0.28,
                                    height: 1
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text('Hết hạn dự đoán sau:',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.2,
                              height: 1,
                              color: ColorApp.colorOrange
                          ),
                        ),
                        const SizedBox(height: 8),
                        CountdownTimer(
                          endTime: DateTime.now().add(Duration(hours: 1, minutes: 5, seconds: 30)),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Text(
                                        'Ticket của  bạn:',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1.3,
                                            color: ColorApp.textGrey3
                                        )
                                    ),
                                    const SizedBox(width: 4),
                                    const Text(
                                        '5',
                                        style: TextStyle(
                                            fontSize: 14,
                                            height: 1.3,
                                            fontWeight: FontWeight.w700
                                        )
                                    ),
                                    const SizedBox(width: 2),
                                    SvgPicture.asset('assets/icons/ticket_2.svg')
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 28,
                                      height: 28,
                                      child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            elevation: 0,
                                            shadowColor: Colors.transparent,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            backgroundColor: Color.fromRGBO(255, 92, 0, 0.1),
                                            padding: EdgeInsets.zero,
                                          ),
                                          onPressed: () {},
                                          child: SvgPicture.asset('assets/icons/info-circle.svg')
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    SizedBox(
                                      height: 28,
                                      child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            elevation: 0,
                                            shadowColor: Colors.transparent,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            backgroundColor: ColorApp.colorOrange2,
                                            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                          ),
                                          onPressed: () {},
                                          child: Row(
                                            children: [
                                              SvgPicture.asset('assets/icons/ticket_3.svg'),
                                              SizedBox(width: 6),
                                              const Text(
                                                  'Bình chọn',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      height: 1,
                                                      fontWeight: FontWeight.w500,
                                                      letterSpacing: -0.28,
                                                      color: Colors.white
                                                  )
                                              ),
                                            ],
                                          )
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            )
                        )

                      ],
                    ),
                  ),
                ) :
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                          flex: 1,
                          child: Container(
                            padding: EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                                color: ColorApp.backgroundGrey4,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  bottomLeft: Radius.circular(8),
                                ),
                                border: Border(
                                    right: BorderSide(color: ColorApp.borderColor4, width: 1)
                                )
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Khớp',
                                  style: TextStyle(
                                      fontSize: 10,
                                      letterSpacing: -0.2,
                                      height: 1,
                                      color: ColorApp.textGrey3
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text('22,1',
                                  style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.48,
                                      height: 1
                                  ),
                                ),
                                const SizedBox(height: 12),
                                const Text('27/02/2025',
                                  style: TextStyle(
                                      fontSize: 10,
                                      letterSpacing: -0.2,
                                      height: 1,
                                      color: ColorApp.textGrey2
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Color.fromRGBO(22, 173, 105, 0.1),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(4),
                                      topRight: Radius.circular(4),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset('assets/icons/arrow-down.svg'),
                                      const SizedBox(width: 4),
                                      const Text(
                                        'Mua: 21.6-22.5',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.2,
                                            height: 1,
                                            color: ColorApp.textGreen
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Color.fromRGBO(243, 63, 51, 0.1),
                                    borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(4),
                                      bottomLeft: Radius.circular(4),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset('assets/icons/arrow-up-1.svg'),
                                      const SizedBox(width: 4),
                                      const Text(
                                        'Bán: 25-27',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.2,
                                            height: 1,
                                            color: ColorApp.colorRed
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )
                      ),
                      Expanded(
                          flex: 1,
                          child: Container(
                            padding: EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: ColorApp.backgroundGrey4,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(8),
                                bottomRight: Radius.circular(8),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                            flex: 1,
                                            child: Text('Cắt lỗ',
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  letterSpacing: -0.2,
                                                  height: 1,
                                                  color: ColorApp.textGrey3
                                              ),
                                            )
                                        ),
                                        Expanded(
                                            flex: 1,
                                            child: Text('20.8',
                                              style: TextStyle(
                                                fontSize: 10,
                                                letterSpacing: -0.2,
                                                height: 1,
                                              ),
                                            )
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Expanded(
                                            flex: 1,
                                            child: Text('%NAV',
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  letterSpacing: -0.2,
                                                  height: 1,
                                                  color: ColorApp.textGrey3
                                              ),
                                            )
                                        ),
                                        Expanded(
                                            flex: 1,
                                            child: Text('0.9%',
                                              style: TextStyle(
                                                fontSize: 10,
                                                letterSpacing: -0.2,
                                                height: 1,
                                              ),
                                            )
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Expanded(
                                            flex: 1,
                                            child: Text('Ghi chú',
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  letterSpacing: -0.2,
                                                  height: 1,
                                                  color: ColorApp.textGrey3
                                              ),
                                            )
                                        ),
                                        Expanded(
                                            flex: 1,
                                            child: Text('---',
                                              style: TextStyle(
                                                fontSize: 10,
                                                letterSpacing: -0.2,
                                                height: 1,
                                              ),
                                            )
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 28,
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          elevation: 0,
                                          shadowColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          backgroundColor: ColorApp.backgroundPurple,
                                          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                                          alignment: Alignment.center
                                      ),
                                      onPressed: _showEditCategory,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset('assets/icons/edit-2.svg'),
                                          const SizedBox(width: 6),
                                          const Text('Chỉnh sửa',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.28,
                                                height: 1,
                                                color: ColorApp.main
                                            ),
                                          )
                                        ],
                                      )
                                  ),
                                )

                              ],
                            ),
                          )
                      )
                    ],
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 0,
                  child:
                  Transform.rotate(
                    angle: math.pi / 2,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isSwitched = !isSwitched;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 36,
                        height: 20,
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: isSwitched ? ColorApp.main : Color.fromRGBO(0, 0, 0, 0.1),
                        ),
                        child: AnimatedAlign(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          alignment: isSwitched ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            width: 16,
                            height: 16,
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isSwitched ? ColorApp.backgroundPurple : Colors.white,
                            ),
                            child: Transform.rotate(
                              angle: -math.pi / 2,
                              child: SvgPicture.asset(
                                'assets/icons/ticket.svg',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        )
    );
  }
}

