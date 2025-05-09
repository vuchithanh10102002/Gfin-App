import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';

class CategoryDragItem extends StatefulWidget {
  const CategoryDragItem({
    super.key, required this.drag,

  });

  final bool drag;

  @override
  _CategoryDragItemState createState() => _CategoryDragItemState();
}

class _CategoryDragItemState extends State<CategoryDragItem> with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;
  int status = 1;

  @override
  Widget build(BuildContext context) {
    return
    Container(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              widget.drag ?
              SvgPicture.asset(
                'assets/icons/menu.svg',
              ) : SizedBox(),
              SizedBox(width: 8),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8)
                ),
                child: Image.asset('assets/images/ava1.png'),
              ),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hoàng Trọng Nam',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.28,
                      height: 1,
                    ),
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
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: '+17%',
                                style: TextStyle(
                                    color: ColorApp.textGreen,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                    letterSpacing: 0.2
                                ),
                              ),
                              TextSpan(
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
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: '18 mã',
                                style: TextStyle(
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
              ),
            ],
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
                  backgroundColor: status == 1 ? ColorApp.backgroundPurple : ColorApp.main,
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                ),
                onPressed: () {},
                child: Row(
                  children: [
                    SvgPicture.asset(
                      status == 1 ? 'assets/icons/pin.svg' : 'assets/icons/pin.svg',
                      color: status == 1 ? ColorApp.textGrey3 : ColorApp.colorPurple,
                      width: 16,
                      height: 16,
                    ),
                    SizedBox(width: 6),
                    Text(status == 1 ? 'Đã ghim' : 'Ghim',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.28,
                          height: 1,
                          color: status == 1 ? ColorApp.textGrey3 : (status == 2 ? Colors.white : ColorApp.textGrey3)
                      ),
                    )
                  ],
                )
            ),
          ),
        ],
      ),
    )
      ;
  }

}

