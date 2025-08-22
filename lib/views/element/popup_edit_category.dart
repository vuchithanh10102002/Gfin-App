import 'package:get/get.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/ai_controllers/category_edit_controller.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_input_container.dart';

import '../../utils/colorApp.dart';


class PopupEditCategory extends StatefulWidget {
  PopupEditCategory({
    super.key, required this.item
  });

  dynamic item;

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
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    _contentController.text = widget.item['ghichu'];

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width - 15,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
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
                      icon: SvgPicture.asset(
                        'assets/icons/icon-x.svg',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Container(
                height: 426,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Obx(
                          () {
                            _nguongmuaController.text = widget.item['purchase_threshold_low'] + '-' + widget.item['purchase_threshold_high'];

                            return TextInputContainer(
                              controller: _nguongmuaController,
                              label: 'Ngưỡng mua',
                              textHint: '21.3-',
                              requiredValue: false,
                              event: () {},
                              error: categoryEditController.nguongmuaError.value != '' ? true : false,
                              errorText: categoryEditController.nguongmuaError.value,
                              sizeLabel: 14,
                              radius: 6,
                              borderColor: ColorApp.borderColor11,
                            );
                          }
                      ),
                      SizedBox(height: 16),
                      Obx(
                        () {
                          _nguongbanController.text = widget.item['sell_threshold_low'] + '-' + widget.item['sell_threshold_high'];

                          return TextInputContainer(
                            controller: _nguongbanController,
                            label: 'Ngưỡng bán',
                            textHint: '25-27',
                            requiredValue: false,
                            event: () {},
                            error: categoryEditController.nguongbanError.value != '' ? true : false,
                            errorText: categoryEditController.nguongbanError.value,
                            sizeLabel: 14,
                            radius: 6,
                            borderColor: ColorApp.borderColor11,
                          );
                        }
                      ),
                      SizedBox(height: 16),
                      Obx(
                        () {
                          _catloController.text = widget.item['stop_loss_value'];

                          return TextInputContainer(
                            controller: _catloController,
                            label: 'Cắt lỗ',
                            textHint: '20.8',
                            requiredValue: false,
                            event: () {},
                            error: categoryEditController.catloError.value != '' ? true : false,
                            errorText: categoryEditController.catloError.value,
                            sizeLabel: 14,
                            radius: 6,
                            borderColor: ColorApp.borderColor11,
                          );
                        }
                      ),
                      SizedBox(height: 16),
                      Obx(
                        () {
                          _navController.text = widget.item['nav_percent'];

                          return TextInputContainer(
                            controller: _navController,
                            label: '%NAV',
                            textHint: '0.9%',
                            requiredValue: false,
                            event: () {},
                            error: categoryEditController.navError.value != '' ? true : false,
                            errorText: categoryEditController.navError.value,
                            sizeLabel: 14,
                            radius: 6,
                            borderColor: ColorApp.borderColor11,
                          );
                        }
                      ),
                      SizedBox(height: 16),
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
                ),
              ),
              SizedBox(height: 16),
              ButtonPrimary(title: 'Lưu', event: () {
                Navigator.of(context).pop();
                categoryEditController.handleAddStock(categoryEditController.portFolioRes.value.data?['id'], widget.item['id'], _nguongmuaController.text, _nguongbanController.text, _catloController.text, _navController.text, _contentController.text);
              },height: 40,)
            ],
          ),
        ),
      ),
    );
  }
}