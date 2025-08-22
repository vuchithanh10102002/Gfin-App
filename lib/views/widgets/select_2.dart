import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../utils/colorApp.dart';

class SelectItem {
  final String label;
  final String iconAsset; // đường dẫn tới asset SVG/PNG
  SelectItem({required this.label, required this.iconAsset});
}

class SelectField extends StatefulWidget {
  final String label;
  final List<SelectItem> items;
  final SelectItem? initialValue;
  final ValueChanged<dynamic>? onChanged;

  const SelectField({
    Key? key,
    required this.label,
    required this.items,
    this.initialValue,
    this.onChanged,
  }) : super(key: key);


  @override
  State<SelectField> createState() => _SelectFieldState();
}

class _SelectFieldState extends State<SelectField> {
  bool _focused = false;
  SelectItem? _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
    _focused = _value != null;
  }

  void _openSelect() async {
    final selected = await showModalBottomSheet<SelectItem>(
      context: context,
      builder: (_) => ListView(
        children: widget.items.map((e) => ListTile(
          leading: Container(
            width: 24,
            height: 24,
            padding: EdgeInsets.all(3.6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: ColorApp.colorGrey3
            ),
            child: Image.network(e.iconAsset,fit: BoxFit.cover,),
          ),
          title: Text(e.label),
          onTap: () => Navigator.pop(context, e),
        )).toList(),
      ),
    );

    if (selected != null) {
      setState(() {
        _value = selected;
        _focused = true;
      });
      if (widget.onChanged != null) {
        widget.onChanged!(selected);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openSelect,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 100),
                    top: _focused ? 10 : 22,
                    left: 0,
                    child: Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: _focused ? 12 : 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 28,
                    left: 0,
                    right: 0,
                    child: _value == null
                        ? const SizedBox.shrink()
                        : Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          padding: EdgeInsets.all(3.6),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: ColorApp.colorGrey3
                          ),
                          child: Image.network(_value!.iconAsset, fit: BoxFit.cover,),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _value!.label,
                          style: const TextStyle(fontSize: 16, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            SvgPicture.asset(
              'assets/icons/arrow-down-3.svg',
              color: _value != null ? ColorApp.colorRed : ColorApp.main,
              width: 24,
              height: 24,
            ),
          ],
        ),
      ),
    );
  }
}