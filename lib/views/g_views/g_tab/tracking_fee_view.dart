import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes.dart';
import '../../../utils/colorApp.dart';
import '../../element/popup_rut_g.dart';
import '../../widgets/button_primary.dart';
import 'dart:math' as math;

class TrackingFeeView extends StatefulWidget {
  const TrackingFeeView({super.key});

  @override
  _TrackingFeeViewState createState() => _TrackingFeeViewState();
}

class _TrackingFeeViewState extends State<TrackingFeeView> {
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  bool isDropdownOpened = false;

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupRutG(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(15, 24, 15, 0),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/bg-coin.png'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(16)
            ),
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Số dư G',
                  style: TextStyle(
                      fontSize: 14,
                      height: 1.45,
                      letterSpacing: -0.28,
                      color: Colors.white
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('300',
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          height: 1.25,
                          color: Colors.white
                      ),
                    ),
                    SizedBox(width: 4),
                    SvgPicture.asset(
                      'assets/icons/coin.svg',
                      width: 36,
                    ),
                  ],
                ),
                SizedBox(height: 26),
                Row(
                  children: [
                    Expanded(
                        flex: 1,
                        child: ButtonPrimary(
                          title: 'Nạp G',
                          color: ColorApp.textPrimary,
                          background: Colors.white,
                          event: () {
                            Get.toNamed(Routes.napG);
                          },
                          icon: 'assets/icons/arrow-up-2.svg',
                          radius: 8,
                        )
                    ),
                    SizedBox(width: 16),
                    Expanded(
                        flex: 1,
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _showPopup,
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                foregroundColor: Colors.white,
                                shadowColor: Colors.transparent,
                                side: const BorderSide(
                                  color: Colors.white,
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
                                  'assets/icons/arrow-down-5.svg',
                                ),
                                SizedBox(width: 8),
                                const Text(
                                  'Rút G',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              ],
                            ),
                          ),
                        )

                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white
            ),
            child: Column(
              children: [
                const Text('Lịch sử giao dịch',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.33
                  ),
                ),
                SizedBox(height: 16),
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
                SizedBox(height: 24),
                SizedBox(
                  height: 284,
                  child: ListView.builder(
                    itemCount: 5,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  padding: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                      color: ColorApp.backgroundRed3,
                                      borderRadius: BorderRadius.circular(100)
                                  ),
                                  child: SvgPicture.asset(
                                    'assets/icons/wallet-add.svg',
                                  ),
                                ),
                                SizedBox(width: 8),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Rút G về ví G-Finance',
                                      style: TextStyle(
                                          fontSize: 14,
                                          height: 1.43
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text('20:30 -20/08/2021',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.33,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text('Số dư G: 300',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.33,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Text('-90',
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          height: 1.43,
                                          color: ColorApp.colorRed
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    SvgPicture.asset(
                                      'assets/icons/coin.svg',
                                      width: 16,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 2),
                                const Text('+100.000đ',
                                  style: TextStyle(
                                      fontSize: 10,
                                      height: 1.6,
                                      color: ColorApp.textGrey2
                                  ),
                                )
                              ],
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
      ),
    );
  }
}