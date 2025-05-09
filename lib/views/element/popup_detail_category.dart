import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';

import '../../utils/colorApp.dart';

class PopupDetailCategory extends StatelessWidget {
  const PopupDetailCategory({super.key, required this.event});
  final void Function() event;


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
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: SvgPicture.asset(
                        'assets/icons/icon-x.svg',
                      )
                    ),
                  ),
                ),
                SizedBox(height: 16),
                const Row(
                  children: [
                    Expanded(
                      flex: 191,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ACB',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              height: 1.5
                            ),
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                'Hose:',
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.43,
                                  color: ColorApp.textGrey3
                                ),
                              ),
                              SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  'Ngân hàng tiền phong bank',
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    height: 1.43,
                                  ),
                                )
                              )
                            ],
                          )
                        ],
                      )
                    ),
                    SizedBox(width: 12),
                    Expanded(
                        flex: 100,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  width:  50,
                                  child: Text(
                                    'Giá:',
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1.43,
                                      color: ColorApp.textGrey3
                                    ),
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '24.7',
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w600,
                                    color: ColorApp.textGreen
                                  ),
                                )
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                SizedBox(
                                  width:  50,
                                  child: Text(
                                    'KHGD:',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        color: ColorApp.textGrey3
                                    ),
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '100 M',
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              ],
                            )
                          ],
                        )
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  height: 2,
                  width: double.infinity,
                  color: ColorApp.borderColor9,
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: ColorApp.backgroundGrey10
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: 'P/E',
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    color: ColorApp.textGrey3
                                  ),
                                ),
                                TextSpan(
                                  text: ' 4',
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w500,
                                    color: ColorApp.textPrimary
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 12),
                          RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: 'RSI',
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                      color: ColorApp.textGrey3
                                  ),
                                ),
                                TextSpan(
                                  text: ' 34.5',
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w500,
                                      color: ColorApp.textPrimary
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 6),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'KLGD bình quân MA5',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                  color: ColorApp.textGrey3
                              ),
                            ),
                            TextSpan(
                              text: ' 120 M',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                fontWeight: FontWeight.w500,
                                color: ColorApp.textPrimary
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 6),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Lợi nhuận Q3/2024',
                              style: TextStyle(
                                  fontSize: 14,
                                  height: 1.43,
                                  color: ColorApp.textGrey3
                              ),
                            ),
                            TextSpan(
                              text: ' 40 tỷ vnđ (',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                fontWeight: FontWeight.w500,
                                  color: ColorApp.textPrimary
                              ),
                            ),
                            TextSpan(
                              text: '+20%',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                fontWeight: FontWeight.w500,
                                color: ColorApp.textGreen
                              ),
                            ),
                            TextSpan(
                              text: ')',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                fontWeight: FontWeight.w500,
                                  color: ColorApp.textPrimary
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 16),
                ButtonPrimary(
                  title: 'Gửi khuyến nghị tới followers',
                  icon: 'assets/icons/share.svg',
                  height: 40,
                  event: event,
                )
              ],
            ),
          ),
        ),
      );
  }

}