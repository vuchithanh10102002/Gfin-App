import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'dart:math' as math;

import '../../../utils/colorApp.dart';


class ThunhapDetail extends StatefulWidget {
  const ThunhapDetail({super.key});

  @override
  _ThunhapDetailState createState() => _ThunhapDetailState();
}

class _ThunhapDetailState extends State<ThunhapDetail> {
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  bool isDropdownOpened = false;
  List<bool> statusList = [true, false, true, false, true];

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return ScreenContainer(
        bg_color: Colors.white,
        padding: 15,
        title: 'Chi tiết thu nhập',
        widget: Container(
          height: bodyHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              const Text('Thời gian',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.71,
                    letterSpacing: -0.2,
                    color: ColorApp.colorGrey2
                ),
              ),
              const SizedBox(height: 6),
              DropdownButton2<String>(
                isExpanded: true,
                hint: const Text('Chọn---', style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                underline: SizedBox(),
                items: itemsSelect.map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                value: selectedValue,
                customButton: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: ColorApp.borderColor8, width: 1.5),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        selectedValue ?? 'Tất cả',
                        style: const TextStyle(fontSize: 16, color: Color(0xFF333333)),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 1.5,
                            height: 16,
                            color: ColorApp.borderColor8,
                          ),
                          SizedBox(width: 8),
                          TweenAnimationBuilder(
                            duration: const Duration(milliseconds: 200),
                            tween: Tween<double>(
                              begin: 0,
                              end: isDropdownOpened ? math.pi : 0,
                            ),
                            builder: (context, angle, child) {
                              return Transform.rotate(
                                angle: angle,
                                child: SvgPicture.asset('assets/icons/down-2.svg'),
                              );
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
                onMenuStateChange: (isOpen) {
                  setState(() {
                    isDropdownOpened = isOpen;
                  });
                },
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Danh mục',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.71,
                    letterSpacing: -0.2,
                    color: ColorApp.colorGrey2
                ),
              ),
              const SizedBox(height: 6),
              DropdownButton2<String>(
                isExpanded: true,
                hint: const Text('Chọn---', style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                underline: SizedBox(),
                items: itemsSelect.map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                value: selectedValue,
                customButton: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: ColorApp.borderColor8, width: 1.5),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        selectedValue ?? 'Tất cả',
                        style: const TextStyle(fontSize: 16, color: Color(0xFF333333)),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 1.5,
                            height: 16,
                            color: ColorApp.borderColor8,
                          ),
                          SizedBox(width: 8),
                          TweenAnimationBuilder(
                            duration: const Duration(milliseconds: 200),
                            tween: Tween<double>(
                              begin: 0,
                              end: isDropdownOpened ? math.pi : 0,
                            ),
                            builder: (context, angle, child) {
                              return Transform.rotate(
                                angle: angle,
                                child: SvgPicture.asset('assets/icons/down-2.svg'),
                              );
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
                onMenuStateChange: (isOpen) {
                  setState(() {
                    isDropdownOpened = isOpen;
                  });
                },
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Thời gian',
                    style: TextStyle(
                        fontSize: 12,
                        height: 1,
                        color: ColorApp.textGrey3
                    ),
                  ),
                  Text(
                    'Số tiền',
                    style: TextStyle(
                        fontSize: 12,
                        height: 1,
                        color: ColorApp.textGrey3
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                  child: ListView.builder(
                    itemCount: 20,
                    shrinkWrap: true,
                    physics: ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.only(bottom: 12, top: 12),
                        decoration: const BoxDecoration(
                            border: Border(bottom: BorderSide(width: 1, color: ColorApp.borderColor14))
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '21:30, 30/01/2024',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.28,
                                  color: ColorApp.textBlue
                              ),
                            ),
                            RichText(
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text: '+10,000,000',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        height: 1.43,
                                        color: ColorApp.textGreen
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'đ',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      height: 1.43,
                                      color: ColorApp.textGreen,
                                      decoration: TextDecoration.underline,
                                      decorationColor: ColorApp.textGreen,
                                      decorationThickness: 1.0,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  )
              )
            ],
          ),
        )


    );
  }


}