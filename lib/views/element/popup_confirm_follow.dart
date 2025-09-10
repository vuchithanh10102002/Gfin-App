import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';

import '../../utils/colorApp.dart';

class PopupConfirmFollow extends StatelessWidget {
  final String image;
  final String title;
  final int g_coin;
  final Color colorButton;
  final Future<void> Function()? event;

  const PopupConfirmFollow({super.key, this.image = '', required this.title, required this.g_coin, this.colorButton = ColorApp.colorRed, this.event});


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
                image != '' ? Image.asset(image) : SizedBox(),
                SizedBox(height: 12),
                Text(title,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                      color: ColorApp.colorRed
                  ),
                ),
                SizedBox(height: 8),
                RichText(
                  // textAlign: TextAlign.right,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Để theo dõi danh mục này bạn cần ${g_coin} ',
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.43,
                            color: ColorApp.textBlue
                        ),
                      ),
                      WidgetSpan(
                        child: SvgPicture.asset(
                          'assets/icons/coin.svg',
                          width: 20,
                        )
                      ),
                      const TextSpan(
                        text: ' . Bạn có muốn theo dõi danh mục này không!',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.43,
                            color: ColorApp.textBlue
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                        flex: 1,
                        child:
                        SizedBox(
                          height: 40,
                          child: FilledButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: BorderSide(color: ColorApp.borderColor8)
                              ),
                              minimumSize: Size.zero,
                              padding: EdgeInsets.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,

                            ),
                            child: const Text(
                              'Hủy',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: ColorApp.textBlue2
                              ),
                            ),
                          ),
                        )

                    ),
                    SizedBox(width: 12),
                    Expanded(
                        flex: 1,
                        child: SizedBox(
                          height: 40,
                          child: FilledButton(
                            onPressed: () {
                              event!();
                              Navigator.of(context).pop();
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: colorButton,
                              foregroundColor: colorButton,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: BorderSide(color: colorButton)
                              ),
                              minimumSize: Size.zero,
                              padding: EdgeInsets.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Xác nhận',
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white
                              ),
                            ),
                          ),
                        )
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
  }
}