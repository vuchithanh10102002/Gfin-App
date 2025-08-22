import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/g_controllers/ruttien_controller.dart';
import 'package:intl/intl.dart';

import '../../controllers/app_controllers/app_data_controller.dart';
import '../../controllers/app_controllers/user_controller.dart';
import '../../utils/colorApp.dart';


class PopupRutG extends StatefulWidget {
  @override

  _PopupRutGState createState() => _PopupRutGState();
}

class _PopupRutGState extends State<PopupRutG> {
  final UserController userController = Get.find<UserController>();
  final RuttienController ruttienController = Get.put(RuttienController());
  final AppDataController appDataController = Get.find<AppDataController>();
  final TextEditingController gController = TextEditingController();
  final TextEditingController moneyController = TextEditingController();
  final NumberFormat currencyFormat = NumberFormat('#,###');

  late int G_RATE;

  @override
  void initState() {
    super.initState();

    // Lắng nghe thay đổi từ TextField số G
    gController.addListener(_onGChanged);
    G_RATE = appDataController.appDataRes.value.data?.configs.conversionRate ?? 0;
  }

  @override
  void dispose() {
    gController.removeListener(_onGChanged);
    gController.dispose();
    moneyController.dispose();
    super.dispose();
  }

  void _onGChanged() {
    String gText = gController.text.replaceAll(',', ''); // Bỏ dấu phay

    if (gText.isEmpty) {
      moneyController.text = '';
      return;
    }

    // Parse số G
    double? gAmount = double.tryParse(gText);
    if (gAmount != null) {
      // Tính số tiền = số G × 835
      double moneyAmount = gAmount * G_RATE;

      // Format số tiền với dấu phân cách
      ruttienController.money.value = moneyAmount;
      moneyController.text = currencyFormat.format(moneyAmount.toInt()) + 'đ';

    } else {
      moneyController.text = '';
    }
  }

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width - 15,
          maxHeight: 308,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Rút G về ví',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  Row(
                    children: [
                      Text('${userController.userRes.value.data!.g_points}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 1.5
                        ),
                      ),
                      SizedBox(width: 4),
                      SvgPicture.asset(
                        'assets/icons/coin.svg',
                        width: 28,
                      )
                    ],
                  )
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Số G rút',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.43,
                            color: ColorApp.textGrey2
                          ),
                        ),
                        SizedBox( height: 6),
                        TextField(
                          controller: gController,
                          keyboardType: TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                            // Formatter để thêm dấu phân cách cho số G
                            TextInputFormatter.withFunction((oldValue, newValue) {
                              if (newValue.text.isEmpty) return newValue;

                              String cleanText = newValue.text.replaceAll(',', '');
                              double? value = double.tryParse(cleanText);

                              if (value != null) {
                                String formatted = currencyFormat.format(value.toInt());
                                return TextEditingValue(
                                  text: formatted,
                                  selection: TextSelection.collapsed(offset: formatted.length),
                                );
                              }
                              return newValue;
                            }),
                          ],
                          decoration: InputDecoration(
                            prefixIcon: Container(
                              padding: EdgeInsets.fromLTRB(16, 13, 5, 13),
                              child: SvgPicture.asset(
                                'assets/icons/coin.svg',
                                width: 20,
                              ),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: ColorApp.borderColor10),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: ColorApp.borderColor10, width: 1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 16),
                            hintText: 'Nhập số G',
                          ),
                        )
                      ],
                    )
                  ),
                  SizedBox(width: 8),
                  Transform.translate(
                    offset: Offset(0, 12),
                    child: const Text(
                      '=',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.4
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Số G rút',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.43,
                                color: ColorApp.textGrey2
                            ),
                          ),
                          SizedBox( height: 6),
                          TextField(
                            controller: moneyController,
                            readOnly: true, // Không cho phép chỉnh sửa trực tiếp
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: ColorApp.borderColor10),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: ColorApp.borderColor10, width: 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 16),
                              hintText: '0',
                              // Màu nền khác để thể hiện read-only
                              fillColor: Colors.grey[50],
                              filled: true,
                            ),
                          )
                        ],
                      )
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Mỗi G tương ứng với $G_RATEđ',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: ColorApp.textGrey3,
                  height: 1.67
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                      flex: 1,
                      child:
                      SizedBox(
                        height: 40,
                        child: FilledButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: BorderSide(color: ColorApp.borderColor8)
                            ),
                            minimumSize: Size.zero,
                            padding: EdgeInsets.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Hủy',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: ColorApp.textBlue2
                            ),
                          ),
                        ),
                      )

                  ),
                  SizedBox(width: 12),
                  Expanded(
                      flex: 1,
                      child: SizedBox(
                        height: 40,
                        child: FilledButton(
                          onPressed: () {
                            ruttienController.handleCashOutToken(gController.text);
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: ColorApp.main,
                            foregroundColor: ColorApp.main,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: BorderSide(color: ColorApp.main)
                            ),
                            minimumSize: Size.zero,
                            padding: EdgeInsets.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Rút',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white
                            ),
                          ),
                        ),
                      )
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}