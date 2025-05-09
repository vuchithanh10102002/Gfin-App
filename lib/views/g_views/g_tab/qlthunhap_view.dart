import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/views/element/slider_month.dart';
import 'package:gfin/views/element/slider_year.dart';

import '../../../app/routes.dart';
import '../../../utils/colorApp.dart';
import '../../element/popup_notify_cmt.dart';
import 'dart:math' as math;

class QlthunhapView extends StatefulWidget {
  const QlthunhapView({super.key});

  @override
  _QlthunhapViewState createState() => _QlthunhapViewState();
}

class _QlthunhapViewState extends State<QlthunhapView> {
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  bool isDropdownOpened = false;
  int _currentIndex = 0;

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotifyCmt(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(15, 24, 15, 0),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/bg_thunhap.png'),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                ),
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Số dư tạm tính',
                      style: TextStyle(
                          fontSize: 14,
                          height: 1.45,
                          letterSpacing: -0.28,
                          color: Colors.white
                      ),
                    ),
                    const SizedBox(height: 4),
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: '1,960,000',
                            style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w600,
                                height: 1.25,
                                color: Colors.white
                            ),
                          ),
                          TextSpan(
                            text: 'đ',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                              height: 1.25,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white,
                              decorationThickness: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.historyTrans);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text('Lịch sử giao dịch',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                                color: Colors.white
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: Colors.white,
                            ),
                            child: IconButton(
                              icon: SvgPicture.asset('assets/icons/arrow_right.svg'),
                              padding: EdgeInsets.zero,
                              onPressed: () {},
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            flex: 1,
                            child: SizedBox(
                              height: 48,
                              child: ElevatedButton(
                                onPressed: () {
                                  // _showPopup;
                                  Get.toNamed(Routes.ruttienView);
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    foregroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    side: const BorderSide(
                                      color: ColorApp.main,
                                      width: 1,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    elevation: 0,
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    alignment: Alignment.center
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/arrow-up-3.svg',
                                    ),
                                    SizedBox(width: 8),
                                    const Text(
                                      'Rút tiền',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: ColorApp.textPrimary
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            )
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          flex: 1,
                          child: SizedBox(
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  side: const BorderSide(
                                    color: ColorApp.colorYellow,
                                    width: 1,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  elevation: 0,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  alignment: Alignment.center
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/coin.svg',
                                    width: 24,
                                  ),
                                  SizedBox(width: 8),
                                  const Text(
                                    'Nạp G',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: ColorApp.textPrimary
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                        )
                      ],
                    ),
                    SizedBox(height: 16),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Số tiền đang chờ duyệt',
                          style: TextStyle(
                              fontSize: 14,
                              color: ColorApp.textBlue
                          ),
                        ),
                        Text(
                          '30,000đ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return Dash(
                            direction: Axis.horizontal,
                            length: constraints.maxWidth,
                            dashLength: 4,
                            dashColor: ColorApp.borderColor13,
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 12),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Số tiền được rút',
                          style: TextStyle(
                              fontSize: 14,
                              color: ColorApp.textBlue
                          ),
                        ),
                        Text(
                          '80,000đ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: ColorApp.textGreen
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Báo cáo thu nhập',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.36
                      ),
                    ),
                    SizedBox(height: 16),
                    DefaultTabController(
                      length: 2,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TabBar(
                            onTap: (index) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                            padding: EdgeInsets.zero,
                            labelPadding: EdgeInsets.zero,
                            isScrollable: false,
                            indicatorColor: ColorApp.main,
                            labelColor: ColorApp.main,
                            dividerColor: Colors.transparent,
                            unselectedLabelColor: ColorApp.textGrey3,
                            indicatorSize: TabBarIndicatorSize.tab,
                            tabs: const [
                              Tab(
                                height: 40,
                                child: Text('Tháng',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                              Tab(
                                height: 40,
                                child: Text('Năm',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Visibility(
                      visible: _currentIndex == 0 ? true : false,
                      child: SliderMonth()
                    ),
                    Visibility(
                        visible: _currentIndex == 1 ? true : false,
                        child: SliderYear()
                    ),
                    SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1,color: ColorApp.borderColor14)
                      ),
                      padding: EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Thưởng',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: ColorApp.colorGrey
                                ),
                              ),
                              SizedBox(width: 4),
                              SvgPicture.asset('assets/icons/info-circle-2.svg')
                            ],
                          ),
                          SizedBox(height: 8),
                          RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: '100.000',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: ColorApp.colorGreen2
                                  ),
                                ),
                                TextSpan(
                                  text: 'đ',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: ColorApp.colorGreen2,
                                    decoration: TextDecoration.underline,
                                    decorationColor: ColorApp.colorGreen2,
                                    decorationThickness: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.thunhapDetail);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Xem chi tiết',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.32,
                              color: ColorApp.main
                            ),
                          ),
                          SizedBox(width: 6),
                          SvgPicture.asset('assets/icons/arrow-next-2.svg')
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 20),
              const Text(
                'Danh sách người theo dõi',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.33
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child:
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    const SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Color.fromRGBO(0, 122, 255, 0.15)
                      ),
                      child: const Text(
                        '333629 người theo dõi',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.28,
                          color: ColorApp.textGrey3,
                          height: 0.71
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                                width: 40,
                                child: const Text(
                                  'STT',
                                  style: TextStyle(
                                      fontSize: 12,
                                      height: 1,
                                      color: ColorApp.textGrey3
                                  ),
                                )
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Tên',
                              style: TextStyle(
                                  fontSize: 12,
                                  height: 1,
                                  color: ColorApp.textGrey3
                              ),
                            ),
                            const SizedBox(width: 12),
                          ],
                        ),
                        const Text(
                          'SĐT',
                          style: TextStyle(
                            fontSize: 12,
                            height: 1,
                            color: ColorApp.textGrey3
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      height: 280,
                      child:
                      ListView.builder(
                        itemCount: 10,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 40,
                                        child: const Text(
                                          '1',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: -0.28
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      const Expanded(
                                          child: Text(
                                            'Chu Dung',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: -0.28
                                            ),
                                          )
                                      )
                                    ],
                                  )
                                ),
                                const Expanded(
                                  child: Text(
                                    '089****645',
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                      fontSize: 14,
                                      letterSpacing: -0.28
                                    ),
                                  )
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}