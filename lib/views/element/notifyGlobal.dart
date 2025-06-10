import 'dart:convert';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

import '../../utils/colorApp.dart';


class NotifyGlobal extends StatefulWidget {
  final List<String> notifications;

  const NotifyGlobal({Key? key, required this.notifications}) : super(key: key);

  @override
  _NotifyGlobalState createState() => _NotifyGlobalState();
}

class _NotifyGlobalState extends State<NotifyGlobal> {
  int currentIndex = 0;
  late String currentText;

  @override
  void initState() {
    super.initState();
    if (widget.notifications.isNotEmpty) {
      currentText = widget.notifications[0];
      _startAutoChange();
    }
  }

  void _startAutoChange() {
    if (widget.notifications.isEmpty) return;

    Future.delayed(Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          currentIndex = (currentIndex + 1) % widget.notifications.length;
          currentText = widget.notifications[currentIndex];
        });
        _startAutoChange();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.notifications.isEmpty) {
      return SizedBox.shrink();
    }

    String combinedText = widget.notifications.join('               ');

    return Container(
      width: double.infinity,
      height: 46,
      padding: EdgeInsets.all(1.5),
      decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF6D47D3),
              Color(0xFFC4B0FF),
              Color(0xFFFDFEFF),
              Color(0xFF432D97),
            ],
            stops: [0.0, 0.345, 0.675, 1.0],
          ),
          borderRadius: BorderRadius.circular(12)
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: ColorApp.backgroundPurple,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/bell-ring.svg',
            ),
            SizedBox(width: 8),
            Expanded(
                child: Marquee(
                  key: ValueKey(combinedText), // Key để maintain state
                  text: combinedText,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.94
                  ),
                  scrollAxis: Axis.horizontal,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  blankSpace: 100.0,
                  velocity: 50.0,
                  pauseAfterRound: Duration(seconds: 0),
                  startPadding: 10.0,
                  accelerationDuration: Duration(seconds: 1),
                  accelerationCurve: Curves.linear,
                  decelerationDuration: Duration(milliseconds: 500),
                  decelerationCurve: Curves.easeOut,
                )
            )
          ],
        ),
      ),
    );
  }
}