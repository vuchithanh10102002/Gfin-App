import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/views/element/slider_home.dart';
import 'package:gfin/views/element/user_list.dart';
import 'package:gfin/views/home_views/home/home_screen.dart';
import 'package:marquee/marquee.dart';

import '../../../utils/colorApp.dart';
import '../../element/category_follow.dart';
import '../../element/category_list.dart';

class HomeIndex extends StatelessWidget {
  const HomeIndex({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Container(
        child:Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 40,
                  child: TextField(
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.43,
                        letterSpacing: -0.2
                    ),
                    decoration: InputDecoration(
                      hintText: 'Tìm kiếm',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.only(left: 40),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 12,
                  child: SvgPicture.asset(
                    'assets/icons/search.svg',
                  )
                )
              ],
            ),
            const SizedBox(height: 20),
            SliderHome(),
            const SizedBox(height: 20),
            //Thanh thông báo chạy chữ
            Container(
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
                        text: 'Kèo VIP vừa tăng 21 người theo dõi',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.94
                        ),
                        scrollAxis: Axis.horizontal,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        blankSpace: 100.0,
                        velocity: 50.0,
                        pauseAfterRound: Duration(seconds: 1),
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
            ),
            const SizedBox(height: 20),
            //Danh mục theo dõi
            CategoryFollow(),
            const SizedBox(height: 20),
            Container(
              height: 88,
              width: double.infinity,
              color: ColorApp.main,
            ),
            const SizedBox(height: 20),
            //Danh sách danh mục
            CategoryList(),
            const SizedBox(height: 20),
            //Xếp hạng chuyên gia
            UserList(),
            const SizedBox(height: 20),
            Container(
              height: 88,
              margin: EdgeInsets.only(bottom: 124),
              width: double.infinity,
              color: ColorApp.main,
            ),
          ],
        ),
      );
  }

}



