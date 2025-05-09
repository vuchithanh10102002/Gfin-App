// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../../utils/colorApp.dart';

class TextAreaContainer extends StatelessWidget {
  final String label;
  final String textHint;
  final bool requiredValue;
  // final bool error;
  // final String errorText;
  final String textButton;
  final Widget? icon;
  final void Function() event;
  final bool isPassword;
  // final TextEditingController controller;
  final FocusNode? focusNode;
  final bool readOnly;
  final Color borderColor;
  final double radius;
  final double sizeLabel;
  final Color colorLabel;
  final FontWeight weightLabel;

  const TextAreaContainer({
    super.key,
    required this.label,
    required this.textHint,
    required this.requiredValue,
    // required this.error,
    // this.errorText = '',
    this.textButton = '',
    this.icon,
    required this.event,
    this.isPassword = false,
    // required this.controller,
    this.focusNode,
    this.readOnly = false,
    this.borderColor = ColorApp.borderColor,
    this.radius = 10,
    this.sizeLabel = 12.0,
    this.colorLabel = ColorApp.textGrey,
    this.weightLabel = FontWeight.w500
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                color: colorLabel,
                fontSize: sizeLabel,
                fontWeight: weightLabel,
                letterSpacing: -0.24,
              ),
            ),
            Text(
              requiredValue ? '*' : '',
              style: TextStyle(
                color: requiredValue ? ColorApp.colorRed : ColorApp.textGrey,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 3,
        ),
        Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              // color: error ? ColorApp.colorRed : ColorApp.borderColor,
              color: borderColor,
              width: 1,
            ),
            color: Colors.transparent,
          ),
          height: 126,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  // controller: controller,
                  onTapOutside: (event) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  obscureText: isPassword,
                  focusNode: focusNode,
                  maxLines: null,
                  expands: true,
                  keyboardType: TextInputType.multiline,
                  readOnly: readOnly,
                  cursorColor: ColorApp.textGrey,
                  style: const TextStyle(color: ColorApp.textPrimary),
                  textAlignVertical: TextAlignVertical.top,
                  textAlign: TextAlign.left,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: textHint,
                    hintStyle: const TextStyle(
                      color: ColorApp.textGrey,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.03,
                      vertical: 8
                    ),
                    suffixIcon: icon != null
                        ? IconButton(
                      onPressed: event,
                      icon: icon ?? const Icon(Icons.remove_red_eye),
                    )
                        : null,
                  ),
                ),
              ),
              Visibility(
                visible: textButton.isNotEmpty,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: Color(0xFFFF6E47),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(4),
                      bottomRight: Radius.circular(4),
                    ),
                  ),
                  child: TextButton(
                    onPressed: () {
                      //
                    },
                    style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 20)),
                    child: Text(
                      textButton,
                      style: const TextStyle(
                        color: ColorApp.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // const SizedBox(
        //   height: 4,
        // ),
        // Visibility(
        //   visible: errorText.isNotEmpty,
        //   child: Text(
        //     errorText,
        //     style: TextStyle(
        //       fontSize: 13,
        //       fontWeight: FontWeight.w400,
        //       color: error ? ColorApp.colorRed : ColorApp.textGrey,
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
