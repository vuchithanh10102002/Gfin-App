import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/element/popup_ticket.dart';

import '../../../utils/colorApp.dart';
import '../../element/popup_history_introduce.dart';

class TicketItem extends StatefulWidget {
  final int type;

  const TicketItem({super.key, required this.type});

  @override
  _TicketItemState createState() => _TicketItemState();
}


class _TicketItemState extends State<TicketItem> {

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupTicket(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child:  Stack(
        children: [
          Row(
            children: [
              Container(
                width: 94,
                height: 100,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/ticket.png'),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.transparent
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.white
                      ),
                      padding: EdgeInsets.all(8),
                      child: SvgPicture.asset('assets/icons/gift.svg'),
                    ),
                    SizedBox(height: 4),
                    const Text(
                      'Người mới',
                      style: TextStyle(
                          fontSize: 12,
                          letterSpacing: -0.24,
                          color: Colors.white
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                  child: Container(
                    height: 100,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(2),
                          bottomRight: Radius.circular(2),
                        ),
                      border: widget.type == 2 ? Border.all(width: 1, color: ColorApp.colorOrange2) : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TICKET 656723',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.32
                          ),
                        ),
                        const Text(
                          'Nhận ngày: 31.03.2025',
                          style: TextStyle(
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            //Nút Đang theo dõi
                            widget.type == 1 ?
                                SizedBox(
                                  height: 22,
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(horizontal: 8),
                                      backgroundColor: ColorApp.backgroundGreen4,
                                      shadowColor: Colors.transparent,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(4)
                                      ),
                                    ),
                                    child: const Text(
                                      'Đang bình chọn',
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: -0.28,
                                          color: ColorApp.textGreen
                                      ),
                                    )
                                  ),
                                )
                              : SizedBox(),

                            //Nút Chọn
                            widget.type == 2 ?
                              SizedBox(
                              height: 22,
                              child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(horizontal: 8),
                                    backgroundColor: ColorApp.colorOrange2,
                                    shadowColor: Colors.transparent,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4)
                                    ),
                                  ),
                                  child: const Text(
                                    'Chọn',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: -0.28,
                                        color: Colors.white
                                    ),
                                  )
                              ),
                            )
                              : SizedBox(),

                            SizedBox(width: widget.type == 1 ? 8 : 0),

                            //Nút Bình chọn & Chi tiết
                            widget.type == 2 ?
                              SizedBox()
                              : SizedBox(
                              height: 22,
                              child: ElevatedButton(
                                onPressed: _showPopup,
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  backgroundColor: Colors.white,
                                  shadowColor: Colors.transparent,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                      side: BorderSide(width: 1, color: ColorApp.colorOrange2)
                                  ),
                                ),
                                child: Text(
                                  widget.type == 1 ? 'Chi tiết' : 'Bình chọn',
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -0.28,
                                      color: ColorApp.colorOrange2
                                  ),
                                )
                              ),
                            ),

                            SizedBox(width: 8),
                            //Nút Quay thưởng
                            widget.type == 0 ? SizedBox(
                              height: 22,
                              child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(horizontal: 8),
                                    backgroundColor: ColorApp.main,
                                    shadowColor: Colors.transparent,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4)
                                    ),
                                  ),
                                  child: const Text(
                                    'Quay thưởng',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: -0.28,
                                        color: Colors.white
                                    ),
                                  )
                              ),
                            ) : SizedBox(),
                          ],
                        ),
                      ],
                    ),
                  )
              )
            ],
          ),

          Positioned(
              top: 4,
              right: -20,
              child: Transform.rotate(
                angle: math.pi / 4,
                child: Container(
                  width: 66,
                  color: ColorApp.colorOrange,
                  child: const Text(
                    'Mới',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.24,
                        color: Colors.white
                    ),
                  ),
                ),
              )
          )
        ],
      ),
    );
  }

}