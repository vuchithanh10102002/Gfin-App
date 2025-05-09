import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'dart:math' as math;

import '../../../../utils/colorApp.dart';
import '../ticket_item.dart';

class KhoTicket extends StatefulWidget {
  const KhoTicket({super.key});

  @override
  _KhoTicketState createState() => _KhoTicketState();
}

class _KhoTicketState extends State<KhoTicket> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;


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
    return Column(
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
              initiallyExpanded: true,
              tilePadding: EdgeInsets.only(right: 16),
              childrenPadding: EdgeInsets.zero,
              collapsedBackgroundColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              onExpansionChanged: (expanded) {
                expanded ? _controller.forward() : _controller.reverse();
              },
              trailing: RotationTransition(
                turns: _iconTurns,
                child: Transform.rotate(
                  angle: math.pi,
                  child: SvgPicture.asset('assets/icons/arrow-square-up.svg'),
                ),
              ),
              title: Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                child: Row(
                  children: [
                    SvgPicture.asset('assets/icons/ticket-plus.svg'),
                    const SizedBox(width: 8),
                    const Text(
                      'Kiếm thêm ticket',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.43
                      ),
                    )
                  ],
                ),
              ),
              children: [
                Container(
                  decoration: const BoxDecoration(
                      border: Border(top: BorderSide(width: 1, color: ColorApp.colorBlue3))
                  ),
                  child: Row(
                    children: [
                      Expanded(
                          flex: 1,
                          child: Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                                border: Border(right: BorderSide(width: 1, color: ColorApp.colorBlue3))
                            ),
                            child: Column(
                              children: [
                                Container(
                                  height: 170,
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset('assets/icons/link.svg', color: ColorApp.main),
                                          SizedBox(width: 4),
                                          const Text(
                                            'Chia sẻ ứng dụng',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                height: 1.3,
                                                color: ColorApp.main
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                      const Text(
                                        'Chia sẻ ứng dụng tới bạn bè, nhận ticket khi có đăng ký mới từ mã chia sẻ của bạn.',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1.33,
                                            color: ColorApp.textGrey3
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Row(
                                        children: [
                                          const Text(
                                            'Nhận từ giới thiệu:',
                                            style: TextStyle(
                                                fontSize: 12,
                                                height: 1.33,
                                                color: ColorApp.textGrey3
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          const Text(
                                            '3',
                                            style: TextStyle(
                                                fontSize: 14,
                                                height: 1.28,
                                                color: ColorApp.main,
                                                fontWeight: FontWeight.w700
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          SvgPicture.asset('assets/icons/ticket_2.svg')
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16),
                                SizedBox(
                                  height: 28,
                                  child: ElevatedButton(
                                    onPressed: () {
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: ColorApp.main,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset('assets/icons/link.svg', color: Colors.white),
                                        SizedBox(width: 6),
                                        const Text(
                                          'Sao chép liên kết',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.white,
                                              letterSpacing: -0.28
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                      ),
                      Expanded(
                          flex: 1,
                          child: Container(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Container(
                                  height: 170,
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset('assets/icons/tick-square.svg', color: ColorApp.colorOrange2),
                                          SizedBox(width: 4),
                                          const Text(
                                            'Bình chọn cổ phiếu',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                height: 1.3,
                                                color: ColorApp.colorOrange2
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                      const Text(
                                        'Nhận về số lượng ticket tương ứng khi dự đoán top cổ phiếu tăng trưởng sau 1 tuần:',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1.33,
                                            color: ColorApp.textGrey3
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("• "),
                                            Expanded(
                                                child: Text(
                                                  "Top 1 - 5 ticket",
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.33,
                                                      color: ColorApp.textGrey3
                                                  ),
                                                )
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("• "),
                                            Expanded(
                                                child: Text(
                                                  "Top 1 - 5 ticket",
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.33,
                                                      color: ColorApp.textGrey3
                                                  ),
                                                )
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("• "),
                                            Expanded(
                                                child: Text(
                                                  "Top 1 - 5 ticket",
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.33,
                                                      color: ColorApp.textGrey3
                                                  ),
                                                )
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("• "),
                                            Expanded(
                                                child: Text(
                                                  "Top 1 - 5 ticket",
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.33,
                                                      color: ColorApp.textGrey3
                                                  ),
                                                )
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("• "),
                                            Expanded(
                                                child: Text(
                                                  "Top 1 - 5 ticket",
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      height: 1.33,
                                                      color: ColorApp.textGrey3
                                                  ),
                                                )
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16),
                                SizedBox(
                                  height: 28,
                                  child: ElevatedButton(
                                    onPressed: () {
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: ColorApp.colorOrange2,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset('assets/icons/tick-square.svg', color: Colors.white),
                                        SizedBox(width: 6),
                                        const Text(
                                          'Bình chọn',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.white,
                                              letterSpacing: -0.28
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                      )
                    ],
                  ),
                )
              ],
            )
        ),
        Container(
          padding: EdgeInsets.all(16),
          color: ColorApp.colorBlue3,
          child: ListView.builder(
            itemCount: 10,
            physics: ClampingScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: TicketItem(type: 0,),
              );
            },
          ),
        )
      ],
    );
  }

}