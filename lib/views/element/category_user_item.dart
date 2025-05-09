import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/popup_notify.dart';

class CategoryUserItem extends StatefulWidget {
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
  _CategoryUserItemState createState() => _CategoryUserItemState();
}

class _CategoryUserItemState extends State<CategoryUserItem> with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;
  int status = 2;


  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotify(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: Image.asset('assets/images/ava1.png'),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Market trends',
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
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('489,234',
                                style: TextStyle(
                                    fontSize: 12,
                                    height: 1,
                                    letterSpacing: -0.24,
                                    color: ColorApp.textGrey2
                                ),
                              ),
                              SizedBox(width: 4),
                              SvgPicture.asset(
                                'assets/icons/following.svg',
                              )
                            ],
                          ),
                          SizedBox(width: 16),
                          Text('18 mã',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1,
                                letterSpacing: -0.24,
                                color: ColorApp.textGrey2
                            ),
                          ),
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
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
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
                              height: 0.7,
                              color: status == 1 ? ColorApp.textGrey3 : (status == 2 ? Colors.white : ColorApp.textGrey3)
                          ),
                        )
                      ],
                    )
                ),
              )
            ],
          ),
          SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.only(right: 20),
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(width: 1, color: ColorApp.borderColor5)
                      )
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tỷ lệ lãi/lỗ BQ ',
                          style: TextStyle(
                            fontSize: 12,
                            height: 1,
                            color: ColorApp.textGrey2,
                            letterSpacing: -0.24
                          ),
                        ),
                        SizedBox(height: 4),
                        Text('17.3%',
                          style: TextStyle(
                              fontSize: 12,
                              height: 1,
                              fontWeight: FontWeight.w600,
                              color: ColorApp.colorGreen,
                              letterSpacing: -0.24
                          ),
                        ),
                      ],
                    ),
                  )
                ),
                Expanded(
                    flex: 1,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: const BoxDecoration(
                          border: Border(
                              right: BorderSide(width: 1, color: ColorApp.borderColor5)
                          )
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Phí hàng tháng',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1,
                                color: ColorApp.textGrey2,
                                letterSpacing: -0.24
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text('9',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1.43,
                                ),
                              ),
                              const SizedBox(width: 4),
                              SvgPicture.asset(
                                'assets/icons/coin.svg',
                              )
                            ],
                          )
                        ],
                      ),
                    )
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Trạng thái',
                          style: TextStyle(
                              fontSize: 12,
                              height: 1,
                              color: ColorApp.textGrey2,
                              letterSpacing: -0.24
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              height: 20,
                              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                  color: ColorApp.colorRed,
                                  borderRadius: BorderRadius.circular(16)
                              ),
                              child: const Text('ĐÃ CHỐT',
                                style: TextStyle(
                                    fontSize: 10,
                                    letterSpacing: 0.4,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    height: 1.2
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                )
              ],
            ),
          )
        ],
      ),
    );
  }

}

