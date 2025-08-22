import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../utils/colorApp.dart';

class TextInput2 extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final String? tooltipMessage;
  final String? suffixIcon;
  final bool readonly;
  final int? maxValue; // Giới hạn số tối đa

  const TextInput2({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.tooltipMessage,
    this.suffixIcon,
    this.readonly = false,
    this.maxValue, // Thêm parameter này
  });

  @override
  State<TextInput2> createState() => _TextInput2State();
}

class _TextInput2State extends State<TextInput2> {
  late FocusNode _focusNode;
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  bool _showTooltip = false;

  bool get _hasFocus => _focusNode.hasFocus;
  bool get _hasText => widget.controller.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()..addListener(_handleFocusChange);
    widget.controller.addListener(() {
      setState(() {});
    });
  }

  void _handleFocusChange() => setState(() {});

  // Kiểm tra có lỗi không (số vượt quá max)
  bool get _hasError {
    if (widget.maxValue == null) return false;
    if (widget.controller.text.isEmpty) return false;

    // Lấy số thực (bỏ dấu phẩy)
    String cleanText = widget.controller.text.replaceAll(',', '');
    final int? value = int.tryParse(cleanText);
    if (value == null) return false;

    return value > widget.maxValue!;
  }

  // Lấy input formatters
  List<TextInputFormatter> _getInputFormatters() {
    List<TextInputFormatter> formatters = [];

    // Nếu là number input
    if (widget.keyboardType == TextInputType.number) {
      formatters.add(FilteringTextInputFormatter.digitsOnly);
      formatters.add(_NumberFormatterWithMax(widget.maxValue));
    }

    return formatters;
  }

  @override
  Widget build(BuildContext context) {
    final bool float = _hasFocus || _hasText;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 64,
          decoration: BoxDecoration(
              color: _hasError ? ColorApp.backgroundRed4 : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: _hasError ? Border.all(width: 1, color: ColorApp.borderColor15) : null
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      // Label
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 100),
                        top: float ? 10 : 22,
                        left: 0,
                        child: Text(
                          widget.label,
                          style: TextStyle(
                            fontSize: float ? 12 : 16,
                            color: ColorApp.textGrey2,
                          ),
                        ),
                      ),
                      Positioned(
                          top: 26,
                          left: 0,
                          right: 0,
                          child: Row(
                            children: [
                              Expanded(
                                  child: TextField(
                                    focusNode: _focusNode,
                                    controller: widget.controller,
                                    keyboardType: widget.keyboardType,
                                    obscureText: widget.obscureText,
                                    inputFormatters: _getInputFormatters(),
                                    readOnly: widget.readonly,
                                    style: const TextStyle(fontSize: 16, height: 1.5),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      isDense: true,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                  )
                              ),
                            ],
                          )
                      ),
                    ],
                  )
              ),
              if (widget.suffixIcon != null)
                SizedBox(width: 10),
              if (widget.suffixIcon != null)
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    GestureDetector(
                        onTap: () => {
                          setState(() {
                            _showTooltip = !_showTooltip;
                          })
                        },
                        child: SvgPicture.asset(
                          widget.suffixIcon ?? '',
                        )
                    ),
                    if (_showTooltip)
                      Positioned(
                          right: -13,
                          top: -45,
                          child: Material(
                            color: Colors.transparent,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.23),
                                        offset: Offset(0, 4),
                                        blurRadius: 16,
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    widget.tooltipMessage ?? '',
                                    style: const TextStyle(
                                        color: ColorApp.textBlue2,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        height: 1.71,
                                        letterSpacing: -0.2
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 20),
                                  child: SvgPicture.asset(
                                    'assets/icons/down-4.svg',
                                  ),
                                )
                              ],
                            ),
                          )
                      )

                  ],
                )
            ],
          ),
        ),

        // Error message khi vượt quá max
        if (_hasError)
          Container(
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.fromLTRB(16, 8, 0, 0),
            child: Text(
              'Số tối đa là ${widget.maxValue}. Vui lòng nhập lại.',
              style: const TextStyle(
                  fontSize: 12,
                  height: 1.33,
                  color: ColorApp.colorRed
              ),
            ),
          )
      ],
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }
}

// Custom InputFormatter để format số và giới hạn max
class _NumberFormatterWithMax extends TextInputFormatter {
  final int? maxValue;
  final NumberFormat _formatter = NumberFormat('#,###');

  _NumberFormatterWithMax(this.maxValue);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Bỏ tất cả dấu phẩy để lấy số thực
    String digitsOnly = newValue.text.replaceAll(',', '');

    final int? value = int.tryParse(digitsOnly);
    if (value == null) {
      return oldValue; // Không phải số
    }

    // Kiểm tra giới hạn max nếu có
    if (maxValue != null && value > maxValue!) {
      return oldValue; // Vượt quá max, giữ giá trị cũ
    }

    // Format số với dấu phẩy
    String formatted = _formatter.format(value);

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}