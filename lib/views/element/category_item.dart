import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/popup_notify.dart';

class CategoryItem extends StatefulWidget {
  // const CategoryItem({
  //   super.key,
  //   this.event,
  //   required this.title,
  //   this.size = double.infinity,
  //   this.background = ColorApp.main,
  //   this.vertical = 14,
  //   this.horizontal = 0,
  //   this.icon,
  //   this.radius = 10
  // });
  //
  // final void Function()? event;
  // final String title;
  // final double? size;
  // final Color background;
  // final double vertical;
  // final double horizontal;
  // final String? icon;
  // final double radius;

  @override
  _CategoryItemState createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;
  int status = 1;


  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotify(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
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
                backgroundColor: status == 1 ? ColorApp.backgroundPurple : (status == 2 ? ColorApp.main : ColorApp.backgroundGrey6) ,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              ),
              onPressed: () {},
              child: Row(
                children: [
                  SvgPicture.asset(
                    status == 1 ? 'assets/icons/tick-circle.svg' : (status == 2 ? 'assets/icons/add.svg' : 'assets/icons/bell-ring-2.svg'),
                  ),
                  SizedBox(width: 6),
                  Text(status == 1 ? 'Đã theo dõi' : (status == 2 ? 'Theo dõi' : 'Hết slot'),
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
    );
  }

}

