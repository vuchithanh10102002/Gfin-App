import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../utils/colorApp.dart';

class ButtonLoginWith extends StatelessWidget {
  const ButtonLoginWith({
    super.key,
    required this.title,
    required this.icon,
    required this.event,
  });

  final String title;
  final String icon;
  final void Function() event;


  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: event,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        side: const BorderSide(color: ColorApp.borderColor, width: 1),
        padding: const EdgeInsets.symmetric(vertical: 15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(icon),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ColorApp.textPrimary,
              letterSpacing: -0.14,
            ),
          )
        ],
      ),
    );
  }
}