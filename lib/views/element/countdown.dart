import 'dart:async';
import 'package:flutter/material.dart';

import '../../utils/colorApp.dart';

class CountdownTimer extends StatefulWidget {
  final DateTime endTime;
  final VoidCallback? onFinished;

  const CountdownTimer({
    Key? key,
    required this.endTime,
    this.onFinished,
  }) : super(key: key);

  @override
  _CountdownTimerState createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  late Timer _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _updateRemaining();
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      _updateRemaining();
    });
  }

  void _updateRemaining() {
    final now = DateTime.now();
    final diff = widget.endTime.difference(now);

    if (diff.isNegative) {
      _timer.cancel();
      widget.onFinished?.call();
      setState(() {
        _remaining = Duration.zero;
      });
    } else {
      setState(() {
        _remaining = diff;
      });
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildTimeBox(String label, String value) {
    return
      Container(
        width: 48,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                height: 1,
                letterSpacing: -0.4
              ),
            ),
            SizedBox(height: 8),
            Text(label.toUpperCase(),
              style: const TextStyle(
                fontSize: 10,
                color: ColorApp.textGrey2,
                height: 1,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.2
              )
            ),
          ],
        ),
      )
      ;
  }

  @override
  Widget build(BuildContext context) {
    final days = _remaining.inDays;
    final hours = _remaining.inHours % 24;
    final minutes = _remaining.inMinutes % 60;
    final seconds = _remaining.inSeconds % 60;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildTimeBox("Ngày", days.toString().padLeft(2, '0')),
        SizedBox(width: 2),
        _buildTimeBox("Giờ", hours.toString().padLeft(2, '0')),
        SizedBox(width: 2),
        _buildTimeBox("Phút", minutes.toString().padLeft(2, '0')),
        SizedBox(width: 2),
        _buildTimeBox("Giây", seconds.toString().padLeft(2, '0')),
      ],
    );
  }
}