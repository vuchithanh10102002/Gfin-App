import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';

import '../../controllers/home_controllers/category_controllers/category_follow_controller.dart';

class CategoryDragItem extends StatefulWidget {
  CategoryDragItem({
    super.key, required this.item, required this.drag, required this.controller
  });

  final bool drag;
  dynamic item;
  CategoryFollowController controller;

  @override
  _CategoryDragItemState createState() => _CategoryDragItemState();
}

class _CategoryDragItemState extends State<CategoryDragItem> with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;
  int status = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                widget.drag ?
                SvgPicture.asset(
                  'assets/icons/menu.svg',
                ) : SizedBox(),
                widget.drag ? SizedBox(width: 8) : SizedBox(),
                Container(
                  clipBehavior: Clip.hardEdge,
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: widget.item['image'] != null &&
                      widget.item['image'].isNotEmpty
                      ? Image.network(
                    widget.item['image'],
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      'assets/images/ava1.png',
                    ),
                    fit: BoxFit.cover,
                  )
                      : Image.asset('assets/images/ava1.png'),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.item['title'],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.28,
                            height: 1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                  color: ColorApp.backgroundGrey3,
                                  borderRadius: BorderRadius.circular(2)
                              ),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: widget.item['avg_profit_loss_txt'],
                                      style: const TextStyle(
                                          color: ColorApp.textGreen,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                          letterSpacing: 0.2
                                      ),
                                    ),
                                    const TextSpan(
                                      text: '/7d',
                                      style: TextStyle(
                                          color: ColorApp.textGrey2,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                          letterSpacing: 0.2
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 4),
                            Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                  color: ColorApp.backgroundPurple,
                                  borderRadius: BorderRadius.circular(2)
                              ),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '${widget.item['total_stock_symbols'] ?? '0'} mã',
                                      style: const TextStyle(
                                          color: ColorApp.main,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                          letterSpacing: 0.2
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 4),
                            Container(
                                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                                decoration: BoxDecoration(
                                    color: Color.fromRGBO(232, 181, 14, 0.2),
                                    borderRadius: BorderRadius.circular(2),
                                    border: Border.all(width: 1, color: ColorApp.colorYellow)
                                ),
                                child:
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/star.svg',
                                    ),
                                    SizedBox(width: 2),
                                    const Text(
                                      '4.5',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                      ),
                                    )
                                  ],
                                )
                            )
                          ],
                        )
                      ],
                    )
                ),
                SizedBox(width: 8),
              ],
            ),
          ),
          SizedBox(
            height: 28,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  backgroundColor: widget.drag ? ColorApp.backgroundPurple : ColorApp.main,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                ),
                onPressed: () => widget.controller.togglePin(widget.item),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/pin.svg',
                      color: widget.drag ? ColorApp.textGrey3 : ColorApp.colorPurple,
                      width: 16,
                      height: 16,
                    ),
                    SizedBox(width: 6),
                    Text(widget.drag ? 'Đã ghim' : 'Ghim',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.28,
                          height: 1,
                          color: widget.drag ? ColorApp.textGrey3 : Colors.white
                      ),
                    )
                  ],
                )
            ),
          ),
        ],
      ),
    );
  }

}

