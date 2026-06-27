import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'dart:math' as math;

import 'countdown.dart';

class HistoryItem extends StatefulWidget {
  const HistoryItem({
    super.key,
    this.item,
    required this.checkFollow
  });

  final dynamic item;
  final bool checkFollow;

  @override
  _HistoryItemState createState() => _HistoryItemState();
}

class _HistoryItemState extends State<HistoryItem> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  bool isSwitched = false;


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
    return !widget.checkFollow ?
        SizedBox(
          height: 34,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset('assets/images/blur.png'),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: ColorApp.backgroundGrey8
                    ),
                    child: SvgPicture.asset('assets/icons/lock-1.svg'),
                  ),
                  SizedBox(width: 4),
                  Opacity(
                    opacity: 0.2,
                    child: SvgPicture.asset('assets/icons/expand_title.svg'),
                  )
                ],
              )
            ],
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
            minTileHeight: 34,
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
          title: SizedBox(
            height: 26,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 60,
                          child: Text(widget.item['title'],
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                height: 1,
                                letterSpacing: 0.36
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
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
                        ),
                        SizedBox(width: 12)
                      ],
                    )
                ),
                Row(
                  children: [
                    Container(
                      height: 22,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                          color: ColorApp.colorGreen,
                          borderRadius: BorderRadius.circular(4)
                      ),
                      child: Text(
                        widget.item['profit_loss_percent_txt'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.28,
                            color: Colors.white
                        ),
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '/${widget.item['hold_days']}d',
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1,
                          letterSpacing: -0.24,
                          color: ColorApp.textGrey2
                      ),
                    ),
                    SizedBox(width: 8),
                  ],
                )
              ],
            ),
          ),
          children: [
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
                          const Text('Lãi/lỗ',
                            style: TextStyle(
                                fontSize: 10,
                                letterSpacing: -0.2,
                                height: 1,
                                color: ColorApp.textGrey3
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(widget.item['profit_loss_percent_txt'],
                                style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.48,
                                    height: 1,
                                    color: ColorApp.colorGreen
                                ),
                              ),
                              SizedBox(width: 4),
                              Text('+13',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.32,
                                  height: 1,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          RichText(
                            text: TextSpan(
                              children: [
                                const TextSpan(
                                  text: 'Nắm giữ trong ',
                                  style: TextStyle(
                                      color: ColorApp.textGrey2,
                                      fontSize: 10,
                                      height: 1,
                                      letterSpacing: -0.2
                                  ),
                                ),
                                TextSpan(
                                  text: '${widget.item['hold_days']} ngày',
                                  style: const TextStyle(
                                      color: ColorApp.textPrimary,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      height: 1,
                                      letterSpacing: -0.2
                                  ),
                                ),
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
                          children: [
                            Text('Ngày mua: ${widget.item['purchase_time']} - ${widget.item['purchase_gio']}',
                              style: const TextStyle(
                                  fontSize: 10,
                                  letterSpacing: -0.2,
                                  height: 1.2,
                                  color: ColorApp.textGrey3
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(22, 173, 105, 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset('assets/icons/arrow-down.svg'),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Giá: ${widget.item['purchase_value']}',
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
                            const SizedBox(height: 8),
                            Text('Ngày bán: ${widget.item['sell_time']} - ${widget.item['sell_gio']}',
                              style: const TextStyle(
                                  fontSize: 10,
                                  letterSpacing: -0.2,
                                  height: 1.2,
                                  color: ColorApp.textGrey3
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(243, 63, 51, 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset('assets/icons/arrow-up-1.svg'),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Giá: ${widget.item['sell_value']}',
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
                  )
                ],
              ),
            )
          ],
        )
        )
    );
  }
}

