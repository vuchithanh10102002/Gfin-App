import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/popup_detail_category.dart';
import 'package:gfin/views/element/popup_edit_category.dart';
import 'package:gfin/views/element/popup_recommend.dart';

import 'countdown.dart';

class CategoryFollowItem extends StatefulWidget {
  CategoryFollowItem({
    super.key, required this.item, this.checkAdmin = false, this.portfolioId = 0
  });

  dynamic item;
  bool checkAdmin;
  int portfolioId;

  @override
  _CategoryFollowItemState createState() => _CategoryFollowItemState();
}

class _CategoryFollowItemState extends State<CategoryFollowItem> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  final ScrollController _scrollController = ScrollController();

  bool isSwitched = false;
  bool status = false;


  void _showPopupRecommend(dynamic stock) {
    showDialog(
      context: context,
      builder: (context) => PopupRecommend(initialValue: true, portfolioId: widget.portfolioId, stockId: stock['id'],),
    );
  }

  void _showPopup(dynamic stock) {
    showDialog(
      context: context,
      builder: (context) => PopupDetailCategory(event: () {_showPopupRecommend(stock);}, stock: stock, portfolioId: widget.portfolioId),
    );
  }

  void _showEditCategory() {
    showDialog(
      context: context,
      // useSafeArea: false,
      builder: (context) => PopupEditCategory(item: widget.item, id: widget.portfolioId),
    );
  }

  void _startScrolling() async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll == 0) return;

    while (mounted) {
      await _scrollController.animateTo(
        maxScroll,
        duration: const Duration(seconds: 5),
        curve: Curves.easeInOut,
      );

      await Future.delayed(const Duration(seconds: 1));

      await _scrollController.animateTo(
        0,
        duration: const Duration(seconds: 5),
        curve: Curves.easeInOut,
      );

      await Future.delayed(const Duration(seconds: 1));
    }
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

    WidgetsBinding.instance.addPostFrameCallback((_) => _startScrolling());
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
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
    Material(
      color: Colors.transparent,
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
            child: SvgPicture.asset('assets/icons/expand_title.svg'),
          ),
          title: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if(widget.checkAdmin) {
                _showPopup(widget.item);
              }
            },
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
                                Text(widget.item['title'],
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      height: 1,
                                      letterSpacing: 1.44
                                  ),
                                ),
                                widget.item['exchange_code'] != '' ?
                                Container(
                                  padding: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                      color: ColorApp.backgroundGrey3
                                  ),
                                  child: Text(widget.item['exchange_code'],
                                    style: const TextStyle(
                                        fontSize: 8,
                                        height: 1,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: 0.16,
                                        color: ColorApp.textGrey3
                                    ),
                                  ),
                                ) : SizedBox()
                              ],
                            )
                        ),
                        SizedBox(width: 12),
                        SizedBox(
                          width: 69.2,
                          child: Text(
                            widget.item['current_value'],
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.28,
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        widget.item['sell_matched_order_value'] != '' ? Expanded(
                          child:
                          SingleChildScrollView(
                            controller: _scrollController,
                            scrollDirection: Axis.horizontal,
                            physics: const NeverScrollableScrollPhysics(),
                            child: RichText(
                                overflow: TextOverflow.visible,
                                softWrap: false,
                                text: TextSpan(
                                    children: [
                                      TextSpan(
                                          text: 'Khớp bán: ',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: ColorApp.colorRed
                                          )
                                      ),
                                      TextSpan(
                                          text: '${widget.item['sell_matched_order_value']}',
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: ColorApp.textPrimary
                                          )
                                      ),
                                    ]
                                )
                            ),
                          )
                        ) : SizedBox()
                      ],
                    )
                ),
                Transform.translate(
                  offset: Offset(5, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // SvgPicture.asset('assets/icons/ticket-tick.svg'),
                      // SizedBox(width: 4),
                      Container(
                        height: 22,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: BoxDecoration(
                            color: widget.item['profit_loss_percent'] == 0 ? ColorApp.colorYellow : (widget.item['profit_loss_percent'] > 0 ? ColorApp.colorGreen : ColorApp.colorRed),
                            borderRadius: BorderRadius.circular(4)
                        ),
                        child: Text(
                          widget.item['profit_loss_percent_txt'] != '' ? widget.item['profit_loss_percent_txt'] : '0.00%',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.28,
                              color: Colors.white
                          ),
                        ),
                      )
                    ],
                  ),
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
                                Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Khớp mua',
                                          style: TextStyle(
                                              fontSize: 10,
                                              letterSpacing: -0.2,
                                              height: 1,
                                              color: ColorApp.colorGreen
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(widget.item['purchase_matched_order_value'] ?? '',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: -0.48,
                                              height: 1
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Text(widget.item['purchase_time'] ?? '',
                                          style: const TextStyle(
                                              fontSize: 8,
                                              letterSpacing: -0.2,
                                              height: 1,
                                              color: ColorApp.textGrey2,
                                            overflow: TextOverflow.visible
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(widget.item['purchase_gio'] ?? '',
                                          style: const TextStyle(
                                              fontSize: 8,
                                              letterSpacing: -0.2,
                                              height: 1,
                                              color: ColorApp.textGrey2,
                                              overflow: TextOverflow.visible
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Khớp bán',
                                          style: TextStyle(
                                              fontSize: 10,
                                              letterSpacing: -0.2,
                                              height: 1,
                                              color: ColorApp.colorRed
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(widget.item['sell_matched_order_value'] ?? '',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: -0.48,
                                              height: 1
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Text(widget.item['sell_time'] ?? '',
                                          style: const TextStyle(
                                              fontSize: 8,
                                              letterSpacing: -0.2,
                                              height: 1,
                                              color: ColorApp.textGrey2,
                                              overflow: TextOverflow.visible
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(widget.item['sell_gio'] ?? '',
                                          style: const TextStyle(
                                              fontSize: 8,
                                              letterSpacing: -0.2,
                                              height: 1,
                                              color: ColorApp.textGrey2,
                                              overflow: TextOverflow.visible
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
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
                                      Text(
                                        'Mua: ${widget.item['purchase_threshold_low']}-${widget.item['purchase_threshold_high']}',
                                        style: const TextStyle(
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
                                      Text(
                                        'Bán: ${widget.item['sell_threshold_low']}-${widget.item['sell_threshold_high']}',
                                        style: const TextStyle(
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
                        
                          // Column(
                          //   children: [
                          //     Container(
                          //       padding: const EdgeInsets.all(4),
                          //       decoration: const BoxDecoration(
                          //         borderRadius: BorderRadius.only(
                          //           topLeft: Radius.circular(8)
                          //         ),
                          //         color: Color.fromRGBO(22, 173, 105, 0.2)
                          //       ),
                          //       child: Row(
                          //         children: [
                          //           SizedBox(
                          //             height: 15,
                          //             width: 29,
                          //             child: ElevatedButton(
                          //               style: ElevatedButton.styleFrom(
                          //                 elevation: 0,
                          //                 shadowColor: Colors.transparent,
                          //                 shape: RoundedRectangleBorder(
                          //                   borderRadius: BorderRadius.circular(2),
                          //                 ),
                          //                 backgroundColor: ColorApp.backgroundGrey3,
                          //                 padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 4),
                          //                 alignment: Alignment.center
                          //               ),
                          //               onPressed: () { },
                          //               child: const Text(
                          //                 'Mua',
                          //                 style: TextStyle(
                          //                     color: ColorApp.colorGreen,
                          //                     fontSize: 10,
                          //                     fontWeight: FontWeight.w500,
                          //                     letterSpacing: -0.02
                          //                 ),
                          //               ),
                          //             ),
                          //           ),
                          //           SizedBox(width: 8),
                          //           Text(
                          //             '${widget.item['purchase_threshold_low']}'
                          //           )
                          //         ],
                          //       ),
                          //     )
                          //   ],
                          // )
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
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Expanded(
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
                                            child: Text(widget.item['stop_loss_value'],
                                              style: const TextStyle(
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
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Expanded(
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
                                            child: Text(widget.item['nav_percent'],
                                              style: const TextStyle(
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
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Expanded(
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
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Text(widget.item['ghichu'],
                                      style: const TextStyle(
                                        fontSize: 10,
                                        letterSpacing: -0.2,
                                        height: 1.2,
                                      ),
                                    )
                                  ],
                                ),
                                if(widget.checkAdmin)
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
                // Positioned(
                //   top: 16,
                //   right: 0,
                //   child:
                //   Transform.rotate(
                //     angle: math.pi / 2,
                //     child: GestureDetector(
                //       onTap: () {
                //         setState(() {
                //           isSwitched = !isSwitched;
                //         });
                //       },
                //       child: AnimatedContainer(
                //         duration: const Duration(milliseconds: 300),
                //         width: 36,
                //         height: 20,
                //         padding: const EdgeInsets.symmetric(horizontal: 2),
                //         decoration: BoxDecoration(
                //           borderRadius: BorderRadius.circular(12),
                //           color: isSwitched ? ColorApp.main : Color.fromRGBO(0, 0, 0, 0.1),
                //         ),
                //         child: AnimatedAlign(
                //           duration: const Duration(milliseconds: 300),
                //           curve: Curves.easeInOut,
                //           alignment: isSwitched ? Alignment.centerRight : Alignment.centerLeft,
                //           child: Container(
                //             width: 16,
                //             height: 16,
                //             padding: EdgeInsets.all(2),
                //             decoration: BoxDecoration(
                //               shape: BoxShape.circle,
                //               color: isSwitched ? ColorApp.backgroundPurple : Colors.white,
                //             ),
                //             child: Transform.rotate(
                //               angle: -math.pi / 2,
                //               child: SvgPicture.asset(
                //                 'assets/icons/ticket.svg',
                //               ),
                //             ),
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                // )
              ],
            )
          ],
        )
        )
    );
  }
}

