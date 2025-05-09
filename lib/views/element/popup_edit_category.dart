import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_input_container.dart';
import 'dart:math' as math;

import '../../utils/colorApp.dart';


class PopupEditCategory extends StatefulWidget {
  @override

  _PopupEditCategoryState createState() => _PopupEditCategoryState();
}

class _PopupEditCategoryState extends State<PopupEditCategory> {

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
                  const Text(
                    'GSW',
                    style: TextStyle(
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
              TextInputContainer(
                label: 'Ngưỡng mua',
                textHint: '21.3-',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                radius: 6,
                borderColor: ColorApp.borderColor11,
              ),
              SizedBox(height: 16),
              TextInputContainer(
                label: 'Ngưỡng bán',
                textHint: '25-27',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                radius: 6,
                borderColor: ColorApp.borderColor11,
              ),
              SizedBox(height: 16),
              TextInputContainer(
                label: 'Cắt lỗ',
                textHint: '20.8',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                radius: 6,
                borderColor: ColorApp.borderColor11,
              ),
              SizedBox(height: 16),
              TextInputContainer(
                label: '%NAV',
                textHint: '0.9%',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                radius: 6,
                borderColor: ColorApp.borderColor11,
              ),
              SizedBox(height: 16),
              TextInputContainer(
                label: 'Ghi chú',
                textHint: '',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                radius: 6,
                borderColor: ColorApp.borderColor11,
              ),
              SizedBox(height: 16),
              ButtonPrimary(title: 'Lưu', event: () {},height: 40,)
            ],
          ),
        ),
      ),
    );
  }
}