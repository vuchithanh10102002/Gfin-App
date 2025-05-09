import 'dart:async';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'dart:math' as math;

import '../../../../utils/colorApp.dart';
import '../ticket_item.dart';

class Quaythuong extends StatefulWidget {

  const Quaythuong({super.key});

  @override
  _QuaythuongState createState() => _QuaythuongState();
}

class _QuaythuongState extends State<Quaythuong> {
  final colors = [
    Color(0xFF2FAF74),
    Color(0xFF39A1E8),
    Color(0xFFE65051),
    Color(0xFFFBA629),
  ];

  final selected = StreamController<int>();

  void _spinWheel() {
    final index = Random().nextInt(8);
    selected.add(index);
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    selected.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          color: ColorApp.colorBlue3,
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                alignment: Alignment.center,
                child: Stack(
                  children: [
                    Container(
                      width: 300,
                      height: 300,
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/bg-vongquay.png'),
                            fit: BoxFit.cover,
                          ),
                          color: Colors.transparent
                      ),
                      child: Center(
                        child: SizedBox(
                          width: 256,
                          height: 256,
                          child:
                          FortuneWheel(
                            animateFirst: false,
                            selected: selected.stream,
                            items: [
                              for (int i = 0; i < 8; i++)
                                FortuneItem(
                                  child: Transform(
                                    transform: Matrix4.identity()
                                      ..translate(70.0, -8)
                                      ..rotateZ(math.pi / 2),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        const Text(
                                          '1',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                              letterSpacing: -0.32,
                                              color: Colors.white
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        SvgPicture.asset('assets/icons/gift-2.svg')
                                      ],
                                    ),
                                  ),
                                  style: FortuneItemStyle(
                                    color: colors[i % 4],
                                    borderColor: colors[i % 4],
                                    borderWidth: 1,
                                  ),
                                ),
                            ],
                            indicators: const <FortuneIndicator>[],
                          ),
                        ),
                      ),
                    ),

                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.center,
                        child: Image.asset('assets/images/vongquay.png'),
                      ),
                    )
                  ],
                ),
              )
              ,

              const SizedBox(height: 32),

              // Nút quay
              ButtonPrimary(
                title: 'Quay với 1 ticket',
                event: _spinWheel,
              ),

              const SizedBox(height: 48),
              const Text(
                'Lịch sử quay thưởng',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.32
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
        Container(
          height: 230,
          child: ListView.builder(
            itemCount: 10,
            physics: ClampingScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(width: 1, color: ColorApp.colorBlue3)
                      )
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset('assets/icons/gift-2.svg'),
                      SizedBox(width: 8),
                      const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '1 tháng VIP',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.28
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '20:45 25.03.2025',
                                style: TextStyle(
                                    fontSize: 14,
                                    letterSpacing: -0.28,
                                    color: ColorApp.textGrey3
                                ),
                              )
                            ],
                          )
                      )

                    ],
                  ),
                )
                ;
            },
          ),
        )
      ],
    );
  }

}