import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/ai_controllers/category_edit_controller.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_input_container.dart';

import '../../utils/colorApp.dart';


class PopupEditCategory extends StatefulWidget {
  PopupEditCategory({
    super.key, required this.item, required this.id
  });

  dynamic item;
  int id;

  @override

  _PopupEditCategoryState createState() => _PopupEditCategoryState();
}

class _PopupEditCategoryState extends State<PopupEditCategory> {
  final CategoryEditController categoryEditController = Get.put(CategoryEditController());

  final TextEditingController _nguongmuaController = TextEditingController();
  final TextEditingController _nguongbanController = TextEditingController();
  final TextEditingController _catloController = TextEditingController();
  final TextEditingController _navController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  @override
  void initState() {
    super.initState();

    categoryEditController.stockAiRes.value.data = null;

    _nguongmuaController.text = widget.item['purchase_threshold_low'] != 'N/A' && widget.item['purchase_threshold_high'] != 'N/A' ? "${widget.item['purchase_threshold_low']}-${widget.item['purchase_threshold_high']}" : '';
    _nguongbanController.text = widget.item['sell_threshold_low'] != 'N/A' && widget.item['sell_threshold_high'] != 'N/A' ? "${widget.item['sell_threshold_low']}-${widget.item['sell_threshold_high']}" : '';
    _catloController.text = widget.item['stop_loss_value'] != 'N/A' ? widget.item['stop_loss_value'] : '';
    _navController.text = widget.item['nav_percent'] != 'N/A' ? widget.item['nav_percent'] : '';
    _contentController.text = widget.item['ghichu'];
  }

  double roundTo2Decimals(double value) {
    return (value * 100).round() / 100;
  }

  @override
  Widget build(BuildContext context) {
    print(widget.item);
    double width = MediaQuery.of(context).size.width;
    return Dialog(
      // insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.9,
              maxWidth: MediaQuery.of(context).size.width - 15,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.item['title'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () => Navigator.of(context).pop(),
                            icon: SvgPicture.asset('assets/icons/icon-x.svg'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: [
                        Stack(
                          children: [
                            Obx(() {
                              if(categoryEditController.stockAiRes.value.data != null) {
                                _nguongmuaController.text = "${categoryEditController.stockAiRes.value.data?['purchase_threshold_low'] == '' ? '0' : categoryEditController.stockAiRes.value.data?['purchase_threshold_low']}-${categoryEditController.stockAiRes.value.data?['purchase_threshold_high'] == '' ? '0' : categoryEditController.stockAiRes.value.data?['purchase_threshold_high']}";
                              }
                              return TextInputContainer(
                                controller: _nguongmuaController,
                                label: 'Ngưỡng mua',
                                textHint: '21.3-',
                                requiredValue: false,
                                event: () {},
                                error: categoryEditController
                                    .nguongmuaError.value.isNotEmpty,
                                errorText: categoryEditController.nguongmuaError.value,
                                sizeLabel: 14,
                                radius: 6,
                                borderColor: ColorApp.borderColor11,
                              );
                            }),
                            Positioned(
                                top: 2,
                                right: 0,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        categoryEditController.handleSetStockAi(widget.item['id'], widget.item['title']);
                                      },
                                      child: Text(
                                        'AI gợi ý',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: ColorApp.main
                                        ),
                                      )
                                    ),
                                    SizedBox(width: 5),
                                  ],
                                )
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        Stack(
                          children: [
                            Obx(() {
                              if(categoryEditController.stockAiRes.value.data != null) {
                                _nguongbanController.text = "${categoryEditController.stockAiRes.value.data?['sell_threshold_low'] == '' ? '0' : categoryEditController.stockAiRes.value.data?['sell_threshold_low']}-${categoryEditController.stockAiRes.value.data?['sell_threshold_high'] == '' ? '0' : categoryEditController.stockAiRes.value.data?['sell_threshold_high']}";
                              }
                              return TextInputContainer(
                                controller: _nguongbanController,
                                label: 'Ngưỡng bán',
                                textHint: '25-27',
                                requiredValue: false,
                                event: () {},
                                error: categoryEditController
                                    .nguongbanError.value.isNotEmpty,
                                errorText:
                                categoryEditController.nguongbanError.value,
                                sizeLabel: 14,
                                radius: 6,
                                borderColor: ColorApp.borderColor11,
                              );
                            }),
                            Positioned(
                                top: 0,
                                right: 0,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                        onTap: () {
                                          categoryEditController.validateNguongMua(_nguongmuaController.text);
                                          if(categoryEditController.nguongmuaError.value == '' && _nguongmuaController.text != '') {
                                            final parts = _nguongmuaController.text.split('-');

                                            final start = double.parse(parts[0]);
                                            final end = double.parse(parts[1]);

                                            _nguongbanController.text = '${roundTo2Decimals(start * 0.05 + start)}-${roundTo2Decimals(end * 0.05 + end)}';
                                          }
                                        },
                                        child: Text(
                                          '+5%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: ColorApp.colorGreen
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 5),
                                    GestureDetector(
                                        onTap: () {
                                          categoryEditController.validateNguongMua(_nguongmuaController.text);
                                          if(categoryEditController.nguongmuaError.value == '' && _nguongmuaController.text != '') {
                                            final parts = _nguongmuaController.text.split('-');

                                            final start = double.parse(parts[0]);
                                            final end = double.parse(parts[1]);

                                            _nguongbanController.text = '${roundTo2Decimals(start * 0.1 + start)}-${roundTo2Decimals(end * 0.1 + end)}';
                                          }
                                        },
                                        child: Text(
                                          '+10%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: ColorApp.colorGreen
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 5),
                                    GestureDetector(
                                        onTap: () {
                                          categoryEditController.validateNguongMua(_nguongmuaController.text);
                                          if(categoryEditController.nguongmuaError.value == '' && _nguongmuaController.text != '') {
                                            final parts = _nguongmuaController.text.split('-');

                                            final start = double.parse(parts[0]);
                                            final end = double.parse(parts[1]);

                                            _nguongbanController.text = '${roundTo2Decimals(start * 0.2 + start)}-${roundTo2Decimals(end * 0.2 + end)}';
                                          }
                                        },
                                        child: Text(
                                          '+20%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: ColorApp.colorGreen
                                          ),
                                        )
                                    ),
                                  ],
                                )
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        Stack(
                          children: [
                            Obx(() {
                              if(categoryEditController.stockAiRes.value.data != null) {
                                _catloController.text = "${categoryEditController.stockAiRes.value.data?['stop_loss_value']}";
                              }
                              return TextInputContainer(
                                controller: _catloController,
                                label: 'Cắt lỗ',
                                textHint: '20.8',
                                requiredValue: false,
                                event: () {},
                                error: categoryEditController
                                    .catloError.value.isNotEmpty,
                                errorText: categoryEditController.catloError.value,
                                sizeLabel: 14,
                                radius: 6,
                                borderColor: ColorApp.borderColor11,
                              );
                            }),
                            Positioned(
                                top: 0,
                                right: 0,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                        onTap: () {
                                          categoryEditController.validateNguongMua(_nguongmuaController.text);
                                          if(categoryEditController.nguongmuaError.value == '' && _nguongmuaController.text != '') {
                                            final parts = _nguongmuaController.text.split('-');

                                            final start = double.parse(parts[0]);

                                            _catloController.text = '${roundTo2Decimals(start) - roundTo2Decimals(start * 0.05)}';
                                          }
                                        },
                                        child: Text(
                                          '-5%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                            color: ColorApp.colorRed
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 5),
                                    GestureDetector(
                                        onTap: () {
                                          categoryEditController.validateNguongMua(_nguongmuaController.text);
                                          if(categoryEditController.nguongmuaError.value == '' && _nguongmuaController.text != '') {
                                            final parts = _nguongmuaController.text.split('-');

                                            final start = double.parse(parts[0]);

                                            _catloController.text = '${roundTo2Decimals(start) - roundTo2Decimals(start * 0.1)}';
                                          }
                                        },
                                        child: Text(
                                          '-10%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: ColorApp.colorRed
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 5),
                                    GestureDetector(
                                        onTap: () {
                                          categoryEditController.validateNguongMua(_nguongmuaController.text);
                                          if(categoryEditController.nguongmuaError.value == '' && _nguongmuaController.text != '') {
                                            final parts = _nguongmuaController.text.split('-');

                                            final start = double.parse(double.parse(parts[0]).toStringAsFixed(2));

                                            _catloController.text = '${roundTo2Decimals(start) - roundTo2Decimals(start * 0.2)}';
                                          }
                                        },
                                        child: Text(
                                          '-20%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: ColorApp.colorRed
                                          ),
                                        )
                                    ),
                                  ],
                                )
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        Stack(
                          children: [
                            Obx(() {
                              if(categoryEditController.stockAiRes.value.data != null) {
                                _navController.text = "${categoryEditController.stockAiRes.value.data?['nav_percent']}";
                              }
                              return TextInputContainer(
                                controller: _navController,
                                label: '%NAV',
                                textHint: '0.9%',
                                requiredValue: false,
                                event: () {},
                                error: categoryEditController
                                    .navError.value.isNotEmpty,
                                errorText: categoryEditController.navError.value,
                                sizeLabel: 14,
                                radius: 6,
                                borderColor: ColorApp.borderColor11,
                              );
                            }),
                            Positioned(
                                top: 0,
                                right: 0,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                        onTap: () {
                                          _navController.text = '10%';
                                        },
                                        child: Text(
                                          '10%',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 5),
                                    GestureDetector(
                                        onTap: () {
                                          _navController.text = '20%';
                                        },
                                        child: Text(
                                          '20%',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 5),
                                    GestureDetector(
                                        onTap: () {
                                          _navController.text = '30%';
                                        },
                                        child: Text(
                                          '30%',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        )
                                    ),
                                  ],
                                )
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextInputContainer(
                          controller: _contentController,
                          label: 'Ghi chú',
                          textHint: '',
                          requiredValue: false,
                          event: () {},
                          sizeLabel: 14,
                          radius: 6,
                          borderColor: ColorApp.borderColor11,
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    ButtonPrimary(
                      title: 'Lưu',
                      height: 40,
                      event: () {
                        Navigator.of(context).pop();
                        categoryEditController.handleEditStock(
                          widget.id,
                          widget.item['id'],
                          _nguongmuaController.text,
                          _nguongbanController.text,
                          _catloController.text,
                          _navController.text,
                          _contentController.text,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}