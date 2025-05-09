import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_area_container.dart';

import '../../utils/colorApp.dart';
import '../menu_views/ticket/ticket_item.dart';
import '../widgets/text_input_container.dart';

class PopupHistoryIntroduce extends StatefulWidget {
  const PopupHistoryIntroduce({Key? key});

  @override
  State<PopupHistoryIntroduce> createState() => _PopupHistoryIntroduceState();
}

class _PopupHistoryIntroduceState extends State<PopupHistoryIntroduce> {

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
                        'Lịch sử giới thiệu',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            height: 1.55
                        ),
                      ),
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
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 1,
                  color: Color.fromRGBO(0, 0, 0, 0.1),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 66,
                          child: const Text(
                            'STT',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1
                            ),
                          )
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Người dùng',
                          style: TextStyle(
                              fontSize: 12,
                              height: 1
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 81,
                      child: const Text(
                        'Thời gian',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: ColorApp.textGrey2
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 152,
                  child: ListView.builder(
                    itemCount: 10,
                    physics: ClampingScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 16,
                                  child: const Text(
                                    '1',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        height: 1,
                                        letterSpacing: -0.28
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(40)
                                  ),
                                  child: Image.asset('assets/images/Avatar.png'),
                                ),
                                SizedBox(width: 12),
                                const Text(
                                  'Chu Quang Anh',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.28,
                                    height: 1,
                                  ),
                                ),
                              ],
                            ),
                            const Text(
                              '24.03.2025',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.28,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 16),
                ButtonPrimary(
                  title: 'Đóng',
                  event: () => Navigator.of(context).pop(),
                  height: 40,
                )
              ],
            ),
          ),
        ),
      );
  }

}