// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../utils/colorApp.dart';

class ButtonPrimary extends StatelessWidget {
  const ButtonPrimary({
    super.key,
    this.event,
    required this.title,
    this.size = double.infinity,
    this.height = 48,
    this.background = ColorApp.main,
    // this.vertical = 14,
    // this.horizontal = 0,
    this.icon,
    this.radius = 10,
    this.color = Colors.white,
    this.textSize = 14
  });

  final void Function()? event;
  final String title;
  final double? size;
  final double? height;
  final Color background;
  // final double vertical;
  // final double horizontal;
  final String? icon;
  final double radius;
  final Color color;
  final double textSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: height,
      child: FilledButton(
        onPressed: event,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          minimumSize: Size.zero,
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon != null
                ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(icon!),
                const SizedBox(width: 12),
              ],
            )
                : const SizedBox(),
            Text(
              title,
              style: TextStyle(
                color: color,
                fontSize: textSize,
                fontWeight: FontWeight.w600
              ),
            ),
          ],
        ),
      ),
    );
  }
}
