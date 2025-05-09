import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'dart:math' as math;

import '../../utils/colorApp.dart';


class PopupNotify extends StatefulWidget {
  @override

  _PopupNotifyState createState() => _PopupNotifyState();
}

class _PopupNotifyState extends State<PopupNotify> {
  bool isSwitched = false;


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
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Cấu hình gửi thông báo',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(
                    height: 24,
                    width: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: SvgPicture.asset(
                        'assets/icons/icon-x.svg',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Row(
                children: [
                  ControlItem(),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Thông báo khi thay đổi trạng thái',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.43,
                      ),
                    )
                  )
                ],
              ),
              SizedBox(height: 24),
              const Row(
                children: [
                  ControlItem(),
                  SizedBox(width: 8),
                  Expanded(
                      child: Text(
                        'Thông báo khi có mã mới',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.43,
                        ),
                      )
                  )
                ],
              ),
              SizedBox(height: 24),
              const Row(
                children: [
                  ControlItem(),
                  SizedBox(width: 8),
                  Expanded(
                      child: Text(
                        'Thông báo khi vào ngưỡng mua',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.43,
                        ),
                      )
                  )
                ],
              ),
              SizedBox(height: 24),
              const Row(
                children: [
                  ControlItem(),
                  SizedBox(width: 8),
                  Expanded(
                      child: Text(
                        'Thông báo khi nào ngưỡng bán',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.43,
                        ),
                      )
                  )
                ],
              ),
              SizedBox(height: 24),
              ButtonPrimary(title: 'Xong', event: () {},height: 40,)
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
