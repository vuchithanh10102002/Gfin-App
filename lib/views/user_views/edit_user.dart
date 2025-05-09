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


class EditUser extends StatefulWidget {
  const EditUser({super.key});

  @override
  _EditUserState createState() => _EditUserState();
}

class _EditUserState extends State<EditUser> {
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  bool isDropdownOpened = false;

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
        title: 'Thông tin tài khoản',
        widget: Container(
          height: bodyHeight,
          width: double.infinity,
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                const Text(
                  'Ảnh danh mục',
                  style: TextStyle(
                    color: ColorApp.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.33,
                  ),
                ),
                SizedBox(height: 6),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(width: 2, color: ColorApp.colorPurple)
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    children: [
                      Image.asset('assets/images/image.png'),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: ClipRRect(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 8.5, sigmaY: 8.5),
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(vertical: 7),
                              color: Color.fromRGBO(152, 100, 255, 0.5),
                              child: Center(
                                child: SvgPicture.asset('assets/icons/camera.svg'),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 16),
                TextInputContainer(
                  label: 'Họ và tên',
                  textHint: 'Nhập họ và tên',
                  requiredValue: true,
                  event: () {},
                  sizeLabel: 14,
                  borderColor: ColorApp.borderColor10,
                  colorLabel: ColorApp.textPrimary,
                  weightLabel: FontWeight.w600,
                  radius: 6,
                ),
                SizedBox(height: 16),
                TextInputContainer(
                  label: 'Email',
                  textHint: 'Nhập email',
                  requiredValue: true,
                  event: () {},
                  sizeLabel: 14,
                  borderColor: ColorApp.borderColor10,
                  colorLabel: ColorApp.textPrimary,
                  weightLabel: FontWeight.w600,
                  radius: 6,
                ),
                SizedBox(height: 16),
                TextInputContainer(
                  label: 'Số điện thoại',
                  textHint: 'Nhập số điện thoại',
                  requiredValue: true,
                  event: () {},
                  sizeLabel: 14,
                  borderColor: ColorApp.borderColor10,
                  colorLabel: ColorApp.textPrimary,
                  weightLabel: FontWeight.w600,
                  radius: 6,
                ),
                SizedBox(height: 16),
                Text(
                  'Thông tin cơ bản'.toUpperCase(),
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.33,
                      color: ColorApp.textGrey2
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Kinh nghiệm đầu tư',
                  style: TextStyle(
                      fontSize: 14,
                      color: ColorApp.textPrimary,
                      fontWeight: FontWeight.w600,
                      height: 1.43
                  ),
                ),
                SizedBox(height: 6),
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
                    height: 44,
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
                SizedBox(height: 16),
                Text(
                  'Trình độ học vấn',
                  style: TextStyle(
                      fontSize: 14,
                      color: ColorApp.textPrimary,
                      fontWeight: FontWeight.w600,
                      height: 1.43
                  ),
                ),
                SizedBox(height: 6),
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
                    height: 44,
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
                SizedBox(height: 16),
                TextInputContainer(
                  label: 'Thành tựu đạt được',
                  textHint: '',
                  requiredValue: true,
                  event: () {},
                  sizeLabel: 14,
                  borderColor: ColorApp.borderColor10,
                  colorLabel: ColorApp.textPrimary,
                  weightLabel: FontWeight.w600,
                  radius: 6,
                ),
                SizedBox(height: 16),
                TextAreaContainer(
                  label: 'Giới thiệu bản thân',
                  textHint: 'Miêu tả về danh mục hoặc giới thiệu về kinh nghiệm của bạn',
                  requiredValue: false,
                  event: () {},
                  sizeLabel: 14,
                  borderColor: ColorApp.borderColor10,
                  colorLabel: ColorApp.textPrimary,
                  weightLabel: FontWeight.w600,
                ),
                SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  child: ButtonPrimary(
                      title: 'Lưu chỉnh sửa',
                      background: ColorApp.main,
                      event: () {},
                      radius: 12
                  ),
                ),
                SizedBox(height: 15),
              ],
            ),
          ),
        )


    );
  }


}