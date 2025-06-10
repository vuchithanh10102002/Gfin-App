import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_input_container.dart';
import 'dart:math' as math;

import '../../utils/colorApp.dart';


class PopupNotifyCmt extends StatefulWidget {
  final String message;
  final String btnConfirmText;
  final String btnCancelText;
  final VoidCallback? onConfirm;

  const PopupNotifyCmt({
    Key? key,
    required this.message,
    this.btnCancelText = 'Hủy',
    this.btnConfirmText = 'Xác nhận',
    this.onConfirm,
  }) : super(key: key);


  @override
  _PopupNotifyCmtState createState() => _PopupNotifyCmtState();
}

class _PopupNotifyCmtState extends State<PopupNotifyCmt> {

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width - 15,
          maxHeight: 308,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Thông báo',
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
              const SizedBox(height: 16),
              Text(widget.message,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.71,
                  letterSpacing: -0.2
                ),
              ),
              const SizedBox(height: 16),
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
                          child: Text(
                            widget.btnCancelText,
                            style: const TextStyle(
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
                          onPressed: widget.onConfirm,
                          style: FilledButton.styleFrom(
                            backgroundColor: ColorApp.main,
                            foregroundColor: ColorApp.main,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: BorderSide(color: ColorApp.main)
                            ),
                            minimumSize: Size.zero,
                            padding: EdgeInsets.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            widget.btnConfirmText,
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