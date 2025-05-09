import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'dart:math' as math;

import '../../../utils/colorApp.dart';


class HistoryTrans extends StatefulWidget {
  const HistoryTrans({super.key});

  @override
  _HistoryTransState createState() => _HistoryTransState();
}

class _HistoryTransState extends State<HistoryTrans> {
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  bool isDropdownOpened = false;
  List<bool> statusList = [true, false, true, false, true];
  int _currentIndex = 0;

  DateTime? _startDate;
  DateTime? _endDate;

  String get _displayText {
    if (_startDate == null || _endDate == null) return 'Chọn khoảng thời gian';
    final format = DateFormat('dd/MM/yyyy');
    return '${format.format(_startDate!)} -> ${format.format(_endDate!)}';
  }

  void _showDateRangePicker() {
    DateTime? tempStartDate = _startDate;
    DateTime? tempEndDate = _endDate;

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Chọn khoảng thời gian",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SfDateRangePicker(
                  selectionMode: DateRangePickerSelectionMode.range,
                  onSelectionChanged: (args) {
                    if (args.value is PickerDateRange) {
                      tempStartDate = args.value.startDate;
                      tempEndDate = args.value.endDate ?? args.value.startDate;
                    }
                  },
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text("Hủy"),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _startDate = tempStartDate;
                        _endDate = tempEndDate;
                      });
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorApp.main,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text("Chọn", style: TextStyle(color: Colors.white),),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;
    return ScreenContainer(
        bg_color: Colors.white,
        content_color: ColorApp.backgroundGrey13,
        padding: 15,
        title: 'Lịch sử giao dịch',
        widget: Container(
          height: bodyHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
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
                      unselectedLabelColor: ColorApp.textGrey2,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabs: const [
                        Tab(
                          height: 40,
                          child: Text('Biến động số dư',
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
                          child: Text('Lịch sử yêu cầu rút',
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
              GestureDetector(
                onTap: _showDateRangePicker,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Thời gian giao dịch',
                              style: TextStyle(
                                  color: ColorApp.textGrey2,
                                  fontSize: 12,
                                  height: 1.33
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              _displayText,
                              style: TextStyle(fontSize: 16, height: 1.5),
                            ),
                          ],
                        )
                      ),
                      SvgPicture.asset(
                        'assets/icons/arrow-down-2.svg',
                      ),
                    ],
                  )
                ),
              ),
              SizedBox(height: 16),
              Visibility(
                visible: _currentIndex == 0 ? true : false,
                child: Container(
                  margin: EdgeInsets.only(bottom: 16),
                  child: const Text(
                    '*Lưu ý: giới hạn khoảng thời gian tìm kiếm trong vòng 3 tháng',
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.33,
                      color: ColorApp.textGrey2
                    ),
                  ),
                )
              ),
              Visibility(
                visible: _currentIndex == 0 ? true : false,
                  child: Expanded(
                    child: ListView.builder(
                      itemCount: 10,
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
                                      'assets/icons/arrow_up_4.svg',
                                      width: 20,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  const Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Rút tiền về TCB****90',
                                        style: TextStyle(
                                            fontSize: 14,
                                            height: 1.43
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text('20/08/2021',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1.33,
                                            color: ColorApp.textGrey2
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text('Số dư ví: *******',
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
                              const Text('-1,100,000đ',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    height: 1.43,
                                    color: ColorApp.colorRed
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  )
              ),
              Visibility(
                  visible: _currentIndex == 1 ? true : false,
                  child: Expanded(
                      child: ListView.builder(
                        itemCount: 10,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.all(16),
                            margin: EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white
                            ),
                            child: const Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Thời gian yêu cầu:',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.66,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                    Text('09:41:20, 20/08/2024',
                                      style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        letterSpacing: -0.24
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Thụ hưởng:',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.66,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text('CHU QUANG ANH',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            height: 1.43
                                          ),
                                        ),
                                        Text('0789454545 - MBBank',
                                          style: TextStyle(
                                              fontSize: 12,
                                              height: 1.66,
                                              color: ColorApp.textGrey2
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Thụ hưởng:',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.66,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                    Text('1,000,000 đ',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.66,
                                          letterSpacing: -0.24
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Mã yêu cầu:',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.66,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                    Text('02384BCTN20596',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.66,
                                          letterSpacing: -0.24
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Trạng thái',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.66,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                    Text('Thành công',
                                      style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.24,
                                        color: ColorApp.colorGreen2
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      )
                  ),
              ),
            ],
          ),
        )


    );
  }


}