import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_area_container.dart';

import '../../utils/colorApp.dart';
import '../menu_views/ticket/ticket_item.dart';
import '../widgets/text_input_container.dart';

class PopupTicket extends StatefulWidget {
  const PopupTicket({Key? key});

  @override
  State<PopupTicket> createState() => _PopupTicketState();
}

class _PopupTicketState extends State<PopupTicket> {

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: width - 15,
            // maxHeight: 257,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Chọn ticket',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            height: 1.55
                        ),
                      ),
                      Row(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                  '5',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      height: 1.25
                                  )
                              ),
                              SizedBox(width: 4),
                              SvgPicture.asset('assets/icons/ticket_2.svg'),
                              SizedBox(width: 15),
                            ],
                          ),
                          SizedBox(width: 24),
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () => Navigator.of(context).pop(),
                                icon: SvgPicture.asset(
                                  'assets/icons/icon-x.svg',
                                )
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 1,
                  color: Color.fromRGBO(0, 0, 0, 0.1),
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 332,
                  child: ListView.builder(
                    itemCount: 10,
                    physics: ClampingScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: TicketItem(type: 2,),
                      );
                    },
                  ),
                ),
                SizedBox(height: 16),
                ButtonPrimary(title: 'Lưu', event: () {},height: 40,)
              ],
            ),
          ),
        ),
      );
  }

}