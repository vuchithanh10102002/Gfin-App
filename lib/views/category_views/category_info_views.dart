import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/%20ranking_views/history_view.dart';
import 'package:gfin/views/element/popup_notify.dart';
import 'dart:math' as math;
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../element/category_follow_item.dart';
import '../element/popup_error.dart';
import '../widgets/button_primary.dart';


class CategoryInfoViews extends StatefulWidget {
  @override
  _CategoryInfoViewsState createState() => _CategoryInfoViewsState();
}

class _CategoryInfoViewsState extends State<CategoryInfoViews>{
  int status = 4;
  bool isExpanded = false;

  int get itemCount => 8;

  List<Widget> items = List.generate(8, (index) => CategoryFollowItem());

  List<dynamic> statisticals1 = [
    {
      'title': 'Tỷ lệ giao dịch có lãi',
      'number': '52.3%',
      'type': 1
    },
    {
      'title': '%Lợi nhuận/năm',
      'number': '33.4%',
      'type': 2
    },
    {
      'title': 'Tỷ lệ lãi bình quân',
      'number': '17.3%',
      'type': 2
    },
    {
      'title': 'Tỷ lệ lỗ bình quân',
      'number': '-5.6%',
      'type': 3
    },
    {
      'title': 'Tổng số giao dịch',
      'number': '493',
      'type': 1
    },
    {
      'title': 'Thời gian nắm giữ',
      'number': '51 ngày',
      'type': 1
    },
  ];

  List<dynamic> statisticals2 = [
    {
      'title': 'CP lãi cao nhất',
      'number': '52.3%',
      'code': 'VIC',
      'type': 2
    },
    {
      'title': 'CP lỗ cao nhất',
      'number': '10%',
      'code': 'MSN',
      'type': 3
    },
    {
      'title': 'CP nắm giữ lâu nhất',
      'number': '245 ngày',
      'code': 'VIC',
      'type': 1
    },
    {
      'title': 'CP nắm giữ ngắn nhất',
      'number': '1 ngày',
      'code': 'PVD',
      'type': 1
    },
  ];

  void _showError() {
    showDialog(
      context: context,
      builder: (context) => PopupError(image: 'assets/images/trash-bin-2.png', title: 'Xóa mã cố phiếu?', content: 'Bạn có chắc chắn muốn xóa mã này không?',),
    );
  }

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotify(),
    );
  }

  void _showHistory() {
    showDialog(
      context: context,
      builder: (context) => HistoryView(),
    );
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          scrolledUnderElevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            padding: EdgeInsets.fromLTRB(0, 5, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          Get.back();
                        },
                        icon: SvgPicture.asset(
                          'assets/icons/back.svg',
                        )
                      ),
                      const Expanded(
                        child: Text(
                          'Market Volatility Patterns',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            height: 1.6,
                          ),
                        )
                      ),
                      SizedBox(width: 24)
                    ],
                  )
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: _showPopup,
                      child: SvgPicture.asset(
                        'assets/icons/setting-4.svg',
                      ),
                    ),
                    SizedBox(width: 20),
                    GestureDetector(
                      onTap: () {},
                      child: SvgPicture.asset(
                        'assets/icons/more.svg',
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        body:
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //avatar info
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1.5, color: ColorApp.colorPurple)
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                                child: Row(
                                  children: [
                                    Container(
                                      width: 55,
                                      height: 55,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8)
                                      ),
                                      child: Image.asset('assets/images/Avatar.png'),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Market Volatility Patterns',
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                height: 1.5,
                                                letterSpacing: -0.32
                                            ),
                                          ),
                                          GestureDetector(
                                            child: Row(
                                              children: [
                                                const Text(
                                                  'Chu Quang Huy',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      height: 1,
                                                      fontWeight: FontWeight.w500,
                                                      color: ColorApp.main,
                                                      letterSpacing: -0.28
                                                  ),
                                                ),
                                                SizedBox(width: 4),
                                                SvgPicture.asset(
                                                  'assets/icons/arrow-next-2.svg',
                                                )
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 12)
                                  ],
                                )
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
                                    backgroundColor: status == 1 ? ColorApp.backgroundPurple : ((status == 2 || status == 4) ? ColorApp.main : ColorApp.backgroundGrey6) ,
                                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                  ),
                                  onPressed: () {},
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        status == 1 ? 'assets/icons/tick-circle.svg' : (status == 2 ? 'assets/icons/add.svg' : (status == 3 ? 'assets/icons/bell-ring-2.svg' : 'assets/icons/edit.svg')),
                                      ),
                                      SizedBox(width: 6),
                                      Text(status == 1 ? 'Đã theo dõi' : (status == 2 ? 'Theo dõi' : (status == 2 ? 'Hết slot' : 'Sửa')),
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: -0.28,
                                            height: 1,
                                            color: status == 1 ? ColorApp.textGrey3 : ((status == 2 || status == 4) ? Colors.white : ColorApp.textGrey3)
                                        ),
                                      )
                                    ],
                                  )
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: ColorApp.backgroundGrey7
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Followers',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.5,
                                            letterSpacing: -0.24,
                                            color: ColorApp.textGrey2,
                                          ),
                                        ),
                                        SizedBox(height: 2),
                                        RichText(
                                          text: const TextSpan(
                                            children: [
                                              TextSpan(
                                                text: '169',
                                                style: TextStyle(
                                                    color: ColorApp.textPrimary,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.43,
                                                    letterSpacing: -0.28
                                                ),
                                              ),
                                              TextSpan(
                                                text: ' / 200',
                                                style: TextStyle(
                                                    color: ColorApp.textGrey2,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.43,
                                                    letterSpacing: -0.28
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                              ),
                              SizedBox(width: 4),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: ColorApp.backgroundGrey7
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Phí hàng tháng',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.5,
                                            letterSpacing: -0.24,
                                            color: ColorApp.textGrey2,
                                          ),
                                        ),
                                        SizedBox(height: 2),
                                        Container(
                                          alignment: Alignment.bottomLeft,
                                          height: 20,
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              const Text(
                                                '9',
                                                style: TextStyle(
                                                    color: ColorApp.textPrimary,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.43,
                                                    letterSpacing: -0.28
                                                ),
                                              ),
                                              SizedBox(width: 4.17),
                                              SvgPicture.asset(
                                                'assets/icons/coin.svg',
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                              )
                            ],
                          ),
                        ),
                        SizedBox(height: 4),
                        IntrinsicHeight(
                          child: Row(
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: ColorApp.backgroundGrey7
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Đánh giá',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.5,
                                            letterSpacing: -0.24,
                                            color: ColorApp.textGrey2,
                                          ),
                                        ),
                                        SizedBox(height: 2),
                                        Container(
                                          alignment: Alignment.center,
                                          height: 20,
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              const Text(
                                                '4.5',
                                                style: TextStyle(
                                                    color: ColorApp.textPrimary,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.43,
                                                    letterSpacing: -0.28
                                                ),
                                              ),
                                              SizedBox(width: 4.17),
                                              Container(
                                                child: Row(
                                                  children: [
                                                    SvgPicture.asset(
                                                      'assets/icons/star-2.svg',
                                                    ),
                                                    SizedBox(width: 2),
                                                    SvgPicture.asset(
                                                      'assets/icons/star-2.svg',
                                                    ),
                                                    SizedBox(width: 2),
                                                    SvgPicture.asset(
                                                      'assets/icons/star-2.svg',
                                                    ),
                                                    SizedBox(width: 2),
                                                    SvgPicture.asset(
                                                      'assets/icons/star-2.svg',
                                                    ),
                                                    SizedBox(width: 2),
                                                    SvgPicture.asset(
                                                      'assets/icons/star-3.svg',
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(width: 4),
                                              const Text(
                                                '(234)',
                                                style: TextStyle(
                                                  color: ColorApp.colorYellow,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.33,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                              ),
                              SizedBox(width: 4),
                              Expanded(
                                  flex: 1,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: ColorApp.backgroundGrey7
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Trạng thái',
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.5,
                                            letterSpacing: -0.24,
                                            color: ColorApp.textGrey2,
                                          ),
                                        ),
                                        SizedBox(height: 2),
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
                                    ),
                                  )
                              )
                            ],
                          ),
                        ),
                        Visibility(
                            visible: status == 4 ? true : false,
                            child: Container(
                              margin: EdgeInsets.only(top: 4),
                              padding: EdgeInsets.all(6),
                              height: 30,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: ColorApp.backgroundPurple,
                                  borderRadius: BorderRadius.circular(8)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/plus-3.svg',
                                  ),
                                  SizedBox(width: 4),
                                  const Text(
                                      'Tạo danh mục mới',
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: ColorApp.main,
                                          letterSpacing: -0.2
                                      )
                                  )
                                ],
                              ),
                            )
                        ),
                        SizedBox(height: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Mô tả: ',
                              style: TextStyle(
                                  fontSize: 14,
                                  letterSpacing: -0.28,
                                  color: ColorApp.textGrey3
                              ),
                            ),
                            Text(
                              'Danh mục này bao gồm những cổ phiếu của các công ty đang phát triển nhanh chóng và có tiềm năng tăng trưởng vượt trội trong tương lai. Đây là những công ty dẫn đầu trong các ngành công nghiệp như công nghệ, chăm sóc sức khỏe, năng lượng tái tạo và thương mại điện tử. Danh mục này bao gồm những cổ phiếu của các công ty đang phát triển nhanh chóng và có tiềm năng tăng trưởng vượt trội trong tương lai. Đây là những công ty dẫn đầu trong các ngành công nghiệp như công nghệ, chăm sóc sức khỏe, năng lượng tái tạo và thương mại điện tử.',
                              style: const TextStyle(
                                fontSize: 14,
                                letterSpacing: -0.28,
                              ),
                              maxLines: isExpanded ? null : 6,
                              overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 19),
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isExpanded = !isExpanded;
                                  });
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(isExpanded ? 'Rút gọn' : 'Xem thêm',
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          height: 1,
                                          letterSpacing: -0.28
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Transform.rotate(
                                      angle: isExpanded ? math.pi : 0,
                                      child: SvgPicture.asset(
                                        'assets/icons/arrow-down-3.svg',
                                      ),
                                    ),
                                  ],
                                )
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  //Thông kê view
                  Visibility(
                    visible: status == 4 ? true : false,
                    child: Container(
                      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                      margin: EdgeInsets.only(bottom: 16),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(width: 1.5, color: ColorApp.colorPurple)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Thống kê',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.36,
                                height: 1.5
                            ),
                          ),
                          const SizedBox(height: 8),
                          Column(
                            children: List.generate((statisticals1.length / 2).ceil(), (rowIndex) {
                                return Row(
                                  children: List.generate(2, (colIndex) {
                                    int boxIndex = rowIndex * 2 + colIndex;
                                    if (boxIndex == statisticals1.length) return Expanded(flex: 1, child: SizedBox());
                                    return Expanded(
                                        flex: 1,
                                        child: Padding(
                                          padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 24, 8),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(statisticals1[boxIndex]['number'],
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w600,
                                                      letterSpacing: -0.28,
                                                      height: 1.43,
                                                      color: statisticals1[boxIndex]['type'] == 1 ? ColorApp.textPrimary : (statisticals1[boxIndex]['type'] == 2 ? ColorApp.textGreen : ColorApp.colorRed)
                                                  )
                                              ),
                                              SizedBox(height: 2),
                                              Text(statisticals1[boxIndex]['title'],
                                                  style: const TextStyle(
                                                      fontSize: 14,
                                                      letterSpacing: -0.28,
                                                      height: 1.43,
                                                      color: ColorApp.textGrey2
                                                  )
                                              ),
                                            ],
                                          ),
                                        )

                                    );
                                  }),
                                );
                              })
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            color: ColorApp.colorPurple,
                            height: 1,
                          ),
                          const SizedBox(height: 16),
                          Column(
                            children: List.generate((statisticals2.length / 2).ceil(), (rowIndex) {
                                return Row(
                                  children: List.generate(2, (colIndex) {
                                    int boxIndex = rowIndex * 2 + colIndex;
                                    if (boxIndex == statisticals2.length) return Expanded(flex: 1, child: SizedBox());
                                    return Expanded(
                                        flex: 1,
                                        child: Padding(
                                          padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 24, 8),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(statisticals2[boxIndex]['code'],
                                                      style: const TextStyle(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w600,
                                                          letterSpacing: -0.28,
                                                          height: 1.43,
                                                      )
                                                  ),
                                                  Text(statisticals2[boxIndex]['number'],
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w600,
                                                          letterSpacing: -0.28,
                                                          height: 1.43,
                                                          color: statisticals2[boxIndex]['type'] == 1 ? ColorApp.textPrimary : (statisticals1[boxIndex]['type'] == 2 ? ColorApp.textGreen : ColorApp.colorRed)
                                                      )
                                                  )
                                                ],
                                              ),
                                              SizedBox(height: 2),
                                              Text(statisticals2[boxIndex]['title'],
                                                style: const TextStyle(
                                                    fontSize: 14,
                                                    letterSpacing: -0.28,
                                                    height: 1.43,
                                                    color: ColorApp.textGrey2
                                                )
                                              ),
                                            ],
                                          ),
                                        )

                                    );
                                  }),
                                );
                              })
                          ),
                        ],
                      ),
                    )
                  ),
                  //Cảnh báo view
                  Visibility(
                    visible: false,
                    child: Container(
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: ColorApp.backgroundRed2,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1.5, color: ColorApp.colorRed)
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 4),
                            child: SvgPicture.asset(
                              'assets/icons/info.svg',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: RichText(
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Danh mục xxx sẽ tạm dừng kể từ ngày',
                                    style: TextStyle(
                                      color: ColorApp.colorRed,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      height: 1.43,
                                      letterSpacing: -0.28
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' 25/03/2025 ',
                                    style: TextStyle(
                                      color: ColorApp.colorRed,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -0.28,
                                      height: 1.43,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '(30 ngày kể từ ngày quyết định xóa). Quyền lợi của bạn vẫn được đảm bảo trong thời gian này.',
                                    style: TextStyle(
                                      color: ColorApp.colorRed,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -0.28,
                                      height: 1.43,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ),

                        ],
                      ),
                    )
                  ),
                  //Hiệu quả view
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1.5, color: ColorApp.colorPurple)
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text(
                              'Hiệu quả',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.36,
                                height: 1.5
                              ),
                            ),
                            GestureDetector(
                              onTap: _showHistory,
                              child: const Text(
                                'Lịch sử lãi/lỗ',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.36,
                                  height: 1.5,
                                  color: ColorApp.main
                                ),
                              ),
                            )

                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text(
                              'Số mã lãi/năm:',
                              style: TextStyle(
                                fontSize: 14,
                                letterSpacing: -0.36,
                                height: 1,
                                color: ColorApp.textGrey3
                              ),
                            ),
                            RichText(
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text: '16',
                                    style: TextStyle(
                                        color: ColorApp.textGreen,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                        letterSpacing: -0.28
                                    ),
                                  ),
                                  TextSpan(
                                    text: '/20',
                                    style: TextStyle(
                                        color: ColorApp.textPrimary,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                        letterSpacing: -0.28
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    '1M',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: ColorApp.textPrimary,
                                        letterSpacing: -0.24,
                                        height: 1
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  SvgPicture.asset(
                                    'assets/icons/arrow-up.svg',
                                    width: 12,
                                  ),
                                  SizedBox(width: 2),
                                  const Text(
                                    '46.9%',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: ColorApp.textGreen,
                                        letterSpacing: -0.24,
                                        height: 1
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  const Text(
                                    '3M',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: ColorApp.textPrimary,
                                        letterSpacing: -0.24,
                                        height: 1
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  SvgPicture.asset(
                                    'assets/icons/arrow-up.svg',
                                    width: 12,
                                  ),
                                  SizedBox(width: 2),
                                  const Text(
                                    '74.4%',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: ColorApp.textGreen,
                                        letterSpacing: -0.24,
                                        height: 1
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  const Text(
                                    '1Y',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: ColorApp.textPrimary,
                                        letterSpacing: -0.24,
                                        height: 1
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  SvgPicture.asset(
                                    'assets/icons/arrow-up.svg',
                                    width: 12,
                                  ),
                                  SizedBox(width: 2),
                                  const Text(
                                    '49.0%',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: ColorApp.textGreen,
                                        letterSpacing: -0.24,
                                        height: 1
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  //Danh sách mã
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Danh sách mã cổ phiếu',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5
                              ),
                            ),
                            Visibility(
                                visible: true,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 2),
                                    Text('Cập nhật: 07/02/2025',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        height: 1.3,
                                        color: ColorApp.textGrey2,
                                        letterSpacing: -0.24,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                )
                            ),
                          ],
                        )
                      ),
                      Visibility(
                        visible: true,
                        child: SizedBox(
                          height: 32,
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                backgroundColor: ColorApp.backgroundPurple,
                                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                              ),
                              onPressed: () {
                                Get.toNamed(Routes.categoryEdit);
                              },
                              child: Row(
                                children: [
                                  SvgPicture.asset('assets/icons/plus-3.svg'),
                                  SizedBox(width: 6),
                                  const Text('Thêm mã',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -0.28,
                                      height: 1,
                                      color: ColorApp.main
                                    ),
                                  )
                                ],
                              )
                          ),
                        )
                      )
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                              width: 60,
                              child: const Text(
                                'Mã CP',
                                style: TextStyle(
                                    fontSize: 12,
                                    height: 1
                                ),
                              )
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Giá hiện tại',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                      ),
                      RichText(
                        textAlign: TextAlign.right,
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: '%Tăng',
                              style: TextStyle(
                                color: ColorApp.textGreen,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1,
                              ),
                            ),
                            TextSpan(
                              text: '/',
                              style: TextStyle(
                                color: ColorApp.textGrey2,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1,
                              ),
                            ),
                            TextSpan(
                              text: 'Giảm',
                              style: TextStyle(
                                color: ColorApp.colorRed,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 8),
                  ListView.builder(
                    itemCount: itemCount,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Slidable(
                          endActionPane: ActionPane(
                            motion: const DrawerMotion(),
                            extentRatio: 0.257,
                            children: [
                              CustomSlidableAction(
                                padding: EdgeInsets.zero,
                                backgroundColor: Colors.transparent,
                                onPressed: (_) {},
                                child: GestureDetector(
                                  onTap: _showError,
                                  child: Container(
                                    width: 80,
                                    height: 40,
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: ColorApp.colorRed,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: SvgPicture.asset(
                                      'assets/icons/trash.svg',
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                          child: items[index],
                        ),
                      );
                    },
                  ),
                  //Khi không có danh mục nào theo dõi
                  Visibility(
                    visible: false,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 16),
                        Image.asset('assets/images/stock-market.png'),
                        SizedBox(height: 8),
                        const Text(
                          'Bạn cần theo dõi danh mục để xem được danh sách mã cố phiếu tiềm năng cũng như nhận được thông báo khuyến nghị sớm nhất từ chuyên gia.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            letterSpacing: -0.28,
                            color: ColorApp.textGrey3
                          )
                        ),
                        SizedBox(height: 50),
                      ],
                    )
                  ),
                ],
              ),
            ),
          )
      )
    );
  }
}

