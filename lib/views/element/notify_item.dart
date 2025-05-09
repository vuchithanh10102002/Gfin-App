import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';

class NotifyItem extends StatelessWidget {
  const NotifyItem({super.key, required this.status});

  final bool status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 1, color: ColorApp.colorPurple)
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(60),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(96, 60, 255, 0.48),
                  offset: Offset(0, 28),
                  blurRadius: 36,
                  spreadRadius: -13.33,
                ),
              ],
              gradient: status ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF4A25E1), // #4A25E1
                  Color(0xFF7B5AFF), // #7B5AFF
                ],
                stops: [0.263, 0.864], // 26.3%, 86.4%
                transform: GradientRotation(15.46 * (3.14159265359 / 180)),
              ) : null,
              color: status ? null : ColorApp.colorRed,
            ),
            child: status ? SvgPicture.asset('assets/icons/beacon.svg') : SvgPicture.asset('assets/icons/info-2.svg'),
          ),
          SizedBox(width: 8),
          Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Danh mục sắp bị xóa',
                    style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        fontWeight: FontWeight.w600,
                        color: status ? ColorApp.textPrimary : ColorApp.colorRed
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text('Danh mục xxx sẽ tạm dừng kể từ ngày 25/03/2025 (30 ngày kể từ ngày quyết định xóa). Quyền lợi của bạn vẫn được đảm bảo trong thời gian này.',
                    style: TextStyle(
                        fontSize: 14,
                        height: 1.43,
                        color: ColorApp.textGrey3
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text('10 phút trước',
                    style: TextStyle(
                        fontSize: 12,
                        height: 1.6,
                        color: ColorApp.textGrey2
                    ),
                  ),
                ],
              )
          ),
        ],
      ),
    );
  }


}

