import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:get/get.dart';

class UserItem extends StatefulWidget {
  final dynamic data;
  final int index;

  const UserItem({
    Key? key,
    this.data,
    required this.index,
  }) : super(key: key);

  @override
  _UserItemState createState() => _UserItemState();
}

class _UserItemState extends State<UserItem> with SingleTickerProviderStateMixin {

  @override
  Widget build(BuildContext context) {
    return 
      GestureDetector(
        onTap: () async {
          UserController userController = Get.find<UserController>();

          await userController.handleGetUserDetail(widget.data['id']);

          Get.toNamed('user-info', arguments: {
            'isAdmin': false,
            'userId': widget.data['id'],
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 16,
                  child: Text(
                    '${widget.index + 1}',
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1,
                        letterSpacing: -0.28
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  clipBehavior: Clip.hardEdge,
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40)
                  ),
                  child: widget.data['avatar'] != null &&
                      widget.data['avatar'].isNotEmpty
                      ? Image.network(
                    widget.data['avatar'],
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      'assets/images/user.png',
                    ),
                    fit: BoxFit.cover,
                  )
                      : Image.asset('assets/images/user.png'),
                ),
                SizedBox(width: 12),
                Text(
                  widget.data['fullname'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.28,
                    height: 1,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                if(widget.data['avg_profit_loss'] != 0)
                  SvgPicture.asset(
                    widget.data['avg_profit_loss'] > 0 ? 'assets/icons/arrow-up.svg' : 'assets/icons/arrow-down-7.svg',
                  ),
                const SizedBox(width: 2),
                Text(
                  widget.data['avg_profit_loss_txt'],
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.28,
                      height: 1,
                      color: widget.data['avg_profit_loss'] == 0 ? ColorApp.colorYellow : (widget.data['avg_profit_loss'] > 0 ? ColorApp.colorGreen : ColorApp.colorRed)
                  ),
                ),
              ],
            )
          ],
        ),
      );
  }

}

