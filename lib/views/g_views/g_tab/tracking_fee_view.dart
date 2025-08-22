import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/g_controllers/tracking_fee_controller.dart';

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
  final TrackingFeeController controller = Get.put(TrackingFeeController());
  final UserController userController = Get.find<UserController>();
  final ScrollController scrollController = ScrollController();
  bool isDropdownOpened = false;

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

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
    userController.handleGetUser();
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      controller.fetchHistoryTrackingFee(isLoadMore: true);
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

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
                borderRadius: BorderRadius.circular(16)),
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Số dư G',
                  style: TextStyle(
                      fontSize: 14,
                      height: 1.45,
                      letterSpacing: -0.28,
                      color: Colors.white),
                ),
                SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                        () => Text(
                          '${userController.userRes.value.data?.g_points ?? 0}',
                          style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
                              height: 1.25,
                              color: Colors.white),
                        )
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
                        )),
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
                                alignment: Alignment.center),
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
                        ))
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12), color: Colors.white),
            child: Column(
              children: [
                const Text(
                  'Lịch sử giao dịch',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600, height: 1.33),
                ),
                SizedBox(height: 16),
                Obx(() => DropdownButton2<String>(
                      isExpanded: true,
                      hint: const Text('Tất cả',
                          style: TextStyle(
                              fontSize: 14, color: Color(0xFF333333))),
                      underline: SizedBox(),
                      items: controller.filterOptions.entries.map((entry) {
                        return DropdownMenuItem<String>(
                          value: entry.key,
                          child: Text(entry.value),
                        );
                      }).toList(),
                      value: controller.currentFilter.value,
                      customButton: Container(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                              color: ColorApp.borderColor8, width: 1.5),
                          color: Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              controller.filterOptions[
                                      controller.currentFilter.value] ??
                                  'Tất cả',
                              style: const TextStyle(
                                  fontSize: 16, color: Color(0xFF333333)),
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
                                      child: SvgPicture.asset(
                                          'assets/icons/down-2.svg'),
                                    );
                                  },
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      onChanged: (value) {
                        controller.setFilter(value ?? '');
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
                    )),
                SizedBox(height: 24),
                Obx(() => SizedBox(
                      height: 284,
                      child: controller.isLoading.value && controller.transactions.isEmpty
                          ? const Center(child: CircularProgressIndicator())
                          : controller.transactions.isEmpty
                              ? const Center(
                                  child: Text(
                                    'Không có giao dịch nào',
                                    style: TextStyle(
                                        fontSize: 14, color: ColorApp.textGrey2),
                                  ),
                                )
                              : ListView.builder(
                                  controller: scrollController,
                                  itemCount: controller.transactions.length +
                                      (controller.hasMore.value ? 1 : 0),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    if (index == controller.transactions.length) {
                                      if (controller.isLoading.value) {
                                        return const Center(
                                          child: Padding(
                                            padding: EdgeInsets.all(16),
                                            child: CircularProgressIndicator(),
                                          ),
                                        );
                                      }
                                      return const SizedBox();
                                    }

                                    final transaction = controller.transactions[index];
                                    final type = transaction['type'] as String;
                                    final title = transaction['title'] as String;
                                    final date = transaction['created'] as String;
                                    final remainingPoints = transaction['remaining_g_point']?.toString() ?? '0';
                                    final gPointText = transaction['g_point_txt'] as String;
                                    final moneyText = transaction['money_txt'] as String;
                                    
                                    final isNegative = type == 'withdraw' || type == 'pay_fee';
                                    final bgColor = isNegative ? ColorApp.backgroundRed3 : ColorApp.backgroundGreen;
                                    final textColor = isNegative ? ColorApp.colorRed : ColorApp.colorGreen;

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
                                                  color: bgColor,
                                                  borderRadius: BorderRadius.circular(100)
                                                ),
                                                child: SvgPicture.asset(
                                                  _getTransactionIcon(type)
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    title,
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                      height: 1.43
                                                    ),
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
                                                    'Số dư G: $remainingPoints',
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
                                          Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    gPointText,
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w500,
                                                      height: 1.43,
                                                      color: textColor,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  SvgPicture.asset(
                                                    'assets/icons/coin.svg',
                                                    width: 16,
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                moneyText,
                                                style: const TextStyle(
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
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
