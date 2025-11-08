import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'dart:math' as math;
import 'package:get/get.dart';

import '../../../controllers/g_controllers/tracking_fee_controller.dart';
import '../../../utils/colorApp.dart';

class HistoryTrans extends StatefulWidget {
  const HistoryTrans({super.key});

  @override
  _HistoryTransState createState() => _HistoryTransState();
}

class _HistoryTransState extends State<HistoryTrans> {
  final TrackingFeeController controller = Get.find<TrackingFeeController>();

  final DateRangePickerController _datePickerController = DateRangePickerController();

  final ScrollController _scrollController = ScrollController();
  bool isDropdownOpened = false;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    controller.fetchHistoryTrackingFee();
    _scrollController.addListener(_scrollListener);

    // ✅ Removed: Không cần khởi tạo lại _datePickerController ở đây nữa
    // _datePickerController = DateRangePickerController();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    // ✅ Fix: Dispose DateRangePickerController
    _datePickerController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (!controller.isLoading.value && controller.hasMore.value) {
        controller.fetchHistoryTrackingFee(isLoadMore: true);
      }
      if (!controller.isLoading2.value && controller.hasMore2.value) {
        controller.fetchHistoryCashOut(isLoadMore: true);
      }
    }
  }

  String get _displayText {
    if (controller.fromDate.value == null || controller.toDate.value == null) {
      return 'Chọn khoảng thời gian';
    }
    final format = DateFormat('dd/MM/yyyy');
    return '${format.format(controller.fromDate.value!)} -> ${format.format(controller.toDate.value!)}';
  }

  void _showDateRangePicker() {
    DateTime? tempStartDate = controller.fromDate.value;
    DateTime? tempEndDate = controller.toDate.value;

    if (controller.fromDate.value != null && controller.toDate.value != null) {
      _datePickerController.selectedRange = PickerDateRange(
          controller.fromDate.value,
          controller.toDate.value
      );
    } else {
      _datePickerController.selectedRange = null;
    }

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
                  controller: _datePickerController,
                  selectionMode: DateRangePickerSelectionMode.range,

                  initialSelectedRange: controller.fromDate.value != null && controller.toDate.value != null
                      ? PickerDateRange(controller.fromDate.value, controller.toDate.value)
                      : null,

                  onSelectionChanged: (args) {
                    if (args.value is PickerDateRange) {
                      tempStartDate = args.value.startDate;
                      tempEndDate = args.value.endDate ?? args.value.startDate;
                    }
                  },

                  // showActionButtons: false, // Tắt built-in buttons vì đã có custom buttons
                  maxDate: DateTime.now(), // Không cho chọn ngày tương lai
                  // monthViewSettings: DateRangePickerMonthViewSettings(
                  //   enableSwipeSelection: false,
                  // ),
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
                      // ✅ Fix: Validate trước khi set
                      if (tempStartDate != null && tempEndDate != null) {
                        // ✅ Enhancement: Kiểm tra khoảng thời gian không quá 3 tháng cho tab đầu
                        if (_currentIndex == 0) {
                          final difference = tempEndDate!.difference(tempStartDate!).inDays;
                          if (difference > 90) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Khoảng thời gian không được vượt quá 3 tháng'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                        }

                        controller.setDateRange(tempStartDate, tempEndDate);
                        controller.setDateRange2(tempStartDate, tempEndDate);

                        // ✅ Enhancement: Tự động fetch data mới khi chọn date
                        if (_currentIndex == 0) {
                          controller.fetchHistoryTrackingFee();
                        } else {
                          controller.fetchHistoryCashOut();
                        }

                        Navigator.pop(ctx);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Vui lòng chọn khoảng thời gian'),
                            backgroundColor: Colors.orange,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorApp.main,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "Chọn",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  String _getTransactionIcon(String? type) {
    switch (type) {
      case 'charge':
        return 'assets/icons/wallet-add.svg';
      case 'withdraw':
        return 'assets/icons/wallet-minus.svg';
      case 'earn_fee':
        return 'assets/icons/arrow-up-2.svg';
      case 'pay_fee':
        return 'assets/icons/arrow-down-5.svg';
      case 'cash_out':
        return 'assets/icons/arrow-down-5.svg';
      default:
        return 'assets/icons/wallet-add.svg';
    }
  }

  // ✅ Enhancement: Thêm method để clear date selection
  void _clearDateSelection() {
    controller.setDateRange(null, null);
    controller.setDateRange2(null, null);
    _datePickerController.selectedRange = null;

    // Fetch lại data
    if (_currentIndex == 0) {
      controller.fetchHistoryTrackingFee();
    } else {
      controller.fetchHistoryCashOut();
    }
  }

  @override
  Widget build(BuildContext context) {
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
                        if (index == 0) {
                          controller.fetchHistoryTrackingFee();
                        } else {
                          controller.fetchHistoryCashOut();
                        }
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
                          child: Text(
                            'Biến động số dư',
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
                          child: Text(
                            'Lịch sử yêu cầu rút',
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
                                      height: 1.33),
                                ),
                                SizedBox(height: 4),
                                Obx(
                                      () => Text(
                                    _displayText,
                                    style: TextStyle(fontSize: 16, height: 1.5),
                                  ),
                                )
                              ],
                            )),
                        SvgPicture.asset(
                          'assets/icons/arrow-down-2.svg',
                        ),
                      ],
                    )
                ),
              ),
              SizedBox(height: 16),
              Visibility(
                  visible: _currentIndex == 0,
                  child: Container(
                    margin: EdgeInsets.only(bottom: 16),
                    child: const Text(
                      '*Lưu ý: giới hạn khoảng thời gian tìm kiếm trong vòng 3 tháng',
                      style: TextStyle(
                          fontSize: 12,
                          height: 1.33,
                          color: ColorApp.textGrey2),
                    ),
                  )),
              // First tab: Biến động số dư
              Visibility(
                visible: _currentIndex == 0,
                child: Expanded(
                  child: Obx(() {
                    if (controller.isLoading.value && controller.transactions.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (controller.transactions.isEmpty) {
                      return const Center(
                        child: Text(
                          'Không có giao dịch nào',
                          style: TextStyle(fontSize: 14, color: ColorApp.textGrey2),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: _scrollController,
                      itemCount: controller.transactions.length + (controller.hasMore.value ? 1 : 0),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        if (index == controller.transactions.length) {
                          if (controller.isLoading.value) {
                            return const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          return const SizedBox();
                        }

                        final transaction = controller.transactions[index];
                        final type = transaction['type'] as String;
                        final amount = transaction['money_txt'];
                        final date = transaction['created'];

                        final isNegative = type == 'withdraw' || type == 'pay_fee' || type == 'cash_out';
                        final amountColor = isNegative ? ColorApp.colorRed : ColorApp.colorGreen2;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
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
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                        color: isNegative ? ColorApp.backgroundRed3 : ColorApp.backgroundGreen,
                                        borderRadius: BorderRadius.circular(100)
                                    ),
                                    child: SvgPicture.asset(
                                      _getTransactionIcon(type),
                                      width: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        transaction['title'],
                                        style: const TextStyle(fontSize: 14, height: 1.43),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        date,
                                        style: const TextStyle(
                                            fontSize: 12,
                                            height: 1.33,
                                            color: ColorApp.textGrey2
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Số dư ví: ${transaction['remaining_g_point']}đ',
                                        style: const TextStyle(
                                            fontSize: 12,
                                            height: 1.33,
                                            color: ColorApp.textGrey2
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              Text(
                                amount,
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    height: 1.43,
                                    color: amountColor
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    );
                  }),
                ),
              ),

              // Second tab: Lịch sử yêu cầu rút
              Visibility(
                visible: _currentIndex == 1,
                child: Expanded(
                  child: Obx(() {
                    if (controller.isLoading2.value && controller.cashOuts.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (controller.cashOuts.isEmpty) {
                      return const Center(
                        child: Text(
                          'Không có yêu cầu rút tiền nào',
                          style: TextStyle(fontSize: 14, color: ColorApp.textGrey2),
                        ),
                      );
                    }

                    return ListView.builder(
                      controller: _scrollController,
                      itemCount: controller.cashOuts.length + (controller.hasMore2.value ? 1 : 0),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        if (index == controller.cashOuts.length) {
                          if (controller.isLoading2.value) {
                            return const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          return const SizedBox();
                        }

                        final cashout = controller.cashOuts[index];
                        final status = cashout['type'] as String?;
                        final statusText = cashout['status_txt'] as String? ?? 'Chờ xử lý';
                        final statusColor = status == 'success'
                            ? ColorApp.colorGreen2
                            : status == 'failed'
                            ? ColorApp.colorRed
                            : ColorApp.colorOrange2;

                        return Container(
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Thời gian yêu cầu:',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        color: ColorApp.textGrey2
                                    ),
                                  ),
                                  Text(
                                    cashout['created'] ?? '',
                                    style: const TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        letterSpacing: -0.24
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Thụ hưởng:',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        color: ColorApp.textGrey2
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        cashout['bank'] ?? '',
                                        style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            height: 1.43
                                        ),
                                      ),
                                      Text(
                                        '${cashout['bank_account_no'] ?? ''} - ${cashout['bank'] ?? ''}',
                                        style: const TextStyle(
                                            fontSize: 12,
                                            height: 1.66,
                                            color: ColorApp.textGrey2
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Số tiền:',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        color: ColorApp.textGrey2
                                    ),
                                  ),
                                  Text(
                                    cashout['money_txt'],
                                    style: const TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        letterSpacing: -0.24
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Mã yêu cầu:',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        color: ColorApp.textGrey2
                                    ),
                                  ),
                                  Text(
                                    cashout['ma_gd'] ?? '',
                                    style: const TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        letterSpacing: -0.24
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Trạng thái',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        color: ColorApp.textGrey2
                                    ),
                                  ),
                                  Text(
                                    statusText,
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.66,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.24,
                                        color: statusColor
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }),
                ),
              ),
            ],
          ),
        ));
  }
}