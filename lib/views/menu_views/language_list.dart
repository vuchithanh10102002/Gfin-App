import 'dart:ui';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'dart:math' as math;

import '../../../utils/colorApp.dart';
import '../widgets/button_primary.dart';
import '../widgets/text_area_container.dart';
import '../widgets/text_input_container.dart';


class LanguageList extends StatefulWidget {
  const LanguageList({super.key});

  @override
  _LanguageListState createState() => _LanguageListState();
}

class _LanguageListState extends State<LanguageList> {
  String? selectedOption;
  int selectedIndex = -1;
  final List<Map<String, String>> options = [
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
    {
      'title': 'Vietnamese',
      'image': 'assets/images/vietnam.png'
    },
  ];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return ScreenContainer(
        bg_color: Colors.white,
        content_color: Colors.white,
        padding: 15,
        button_title: 'Lưu',
        event: () {},
        title: 'Chọn ngôn ngữ',
        widget: Container(
          height: bodyHeight,
          width: double.infinity,
          padding: EdgeInsets.only(top: 20, bottom: 20),
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(options.length, (index) {
                final item = options[index];
                final isSelected = selectedIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        item['image']!,
                        width: 32,
                        height: 32,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              border: const Border(
                                  bottom: BorderSide(color: Color.fromRGBO(118, 118, 128, 0.12),  width: 1)
                              ),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Container(
                                    height: 32,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      item['title']!,
                                      style: const TextStyle(fontSize: 14, height: 1.43),
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    width: 20,
                                    height: 20,
                                    padding: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        color: ColorApp.main
                                    ),
                                    child: SvgPicture.asset(
                                      'assets/icons/check-1.svg',
                                    ),
                                  )
                                else
                                  Container(
                                    width: 20,
                                    height: 20,
                                    padding: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        color: Colors.white,
                                        border: Border.all(width: 1, color: ColorApp.borderColor17)
                                    ),
                                  )
                              ],
                            ),
                          )
                      )
                    ],
                  ),
                );
              }),
            ),
          ),
        )


    );
  }


}