import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_input_container.dart';
import 'dart:math' as math;

import '../../utils/colorApp.dart';


class PopupRutG extends StatefulWidget {
  @override

  _PopupRutGState createState() => _PopupRutGState();
}

class _PopupRutGState extends State<PopupRutG> {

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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Rút G về ví',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  Row(
                    children: [
                      Text('300',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 1.5
                        ),
                      ),
                      SizedBox(width: 4),
                      SvgPicture.asset(
                        'assets/icons/coin.svg',
                        width: 28,
                      )
                    ],
                  )
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Số G rút',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.43,
                            color: ColorApp.textGrey2
                          ),
                        ),
                        SizedBox( height: 6),
                        TextField(
                          decoration: InputDecoration(
                            prefixIcon: Container(
                              padding: EdgeInsets.fromLTRB(16, 13, 5, 13),
                              child: SvgPicture.asset(
                                'assets/icons/coin.svg',
                                width: 20,
                              ),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: ColorApp.borderColor10),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: ColorApp.borderColor10, width: 1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 16),
                          ),
                        )
                      ],
                    )
                  ),
                  SizedBox(width: 8),
                  Transform.translate(
                    offset: Offset(0, 12),
                    child: const Text(
                      '=',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.4
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Số G rút',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.43,
                                color: ColorApp.textGrey2
                            ),
                          ),
                          SizedBox( height: 6),
                          TextField(
                            decoration: InputDecoration(
                              prefixIcon: Container(
                                padding: EdgeInsets.fromLTRB(12, 7, 5, 0),
                                child: const Text('đ',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 14,
                                    letterSpacing: -0.2
                                  ),
                                ),
                              ),
                              prefixIconConstraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 32,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: ColorApp.borderColor10),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: ColorApp.borderColor10, width: 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 16),
                            ),
                          )
                        ],
                      )
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Mỗi G tương ứng với 853đ',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: ColorApp.textGrey3,
                  height: 1.67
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
                            'Hủy',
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
                          onPressed: () {},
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
                          child: const Text(
                            'Rút',
                            style: TextStyle(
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

class ControlItem extends StatefulWidget {
  final bool initialValue;

  const ControlItem({
    Key? key,
    this.initialValue = false,
  }) : super(key: key);

  @override
  State<ControlItem> createState() => _ControlItemState();
}

class _ControlItemState extends State<ControlItem> {

  late bool isSwitched;

  @override
  void initState() {
    super.initState();
    isSwitched = widget.initialValue;
  }

  void _toggleSwitch() {
    setState(() {
      isSwitched = !isSwitched;
    });
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleSwitch,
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
          ),
        ),
      ),
    );
  }
}
