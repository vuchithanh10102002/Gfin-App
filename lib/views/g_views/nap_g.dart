import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:get/get.dart';

import '../../utils/colorApp.dart';

class NapG extends StatefulWidget {
  const NapG({super.key});

  @override
  _NapGState createState() => _NapGState();
}

class _NapGState extends State<NapG> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        top: true,
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            flexibleSpace: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(width: 1, color: Color.fromRGBO(0, 0, 0, 0.1)))
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: SvgPicture.asset(
                          'assets/icons/icon-x.svg',
                        ),
                      ),
                      SizedBox(width: 8),
                      const Text('Chọn gói nạp',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SvgPicture.asset(
                    'assets/icons/Vip1.svg',
                  )
                ],
              ),
            ),
          ),
          body: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Column(
                children: [
                  const Text(
                    'Nạp G để gia nhập hội viên VIP và theo dõi danh mục chứng khoán ngay!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      height: 1.55
                    ),
                  ),
                  SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {},
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: ColorApp.backgroundGrey4,
                                border: Border.all(width: 2, color: ColorApp.colorYellow2)
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '1 tháng',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      height: 1.5,
                                      color: ColorApp.colorOrange2
                                  ),
                                ),
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/coin.svg',
                                      width: 24,
                                    ),
                                    SizedBox(width: 4),
                                    const Text('300',
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                          height: 1.33
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 24),
                                const Text('\$10.00/tháng',
                                  style: TextStyle(
                                      fontSize: 12,
                                      height: 1.5
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                      ),
                      SizedBox(width: 8),
                      Expanded(
                          child: GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: ColorApp.backgroundGrey4,
                                  border: Border.all(width: 2, color: ColorApp.colorYellow2)
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '1 tháng',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        height: 1.5,
                                        color: ColorApp.colorOrange2
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/icons/coin.svg',
                                        width: 24,
                                      ),
                                      SizedBox(width: 4),
                                      const Text('300',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            height: 1.33
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 24),
                                  const Text('\$10.00/tháng',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.5
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                      ),
                      SizedBox(width: 8),
                      Expanded(
                          child: GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: ColorApp.backgroundGrey4,
                                  border: Border.all(width: 2, color: ColorApp.colorYellow2)
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '1 tháng',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        height: 1.5,
                                        color: ColorApp.colorOrange2
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/icons/coin.svg',
                                        width: 24,
                                      ),
                                      SizedBox(width: 4),
                                      const Text('300',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                            height: 1.33
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 24),
                                  const Text('\$10.00/tháng',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1.5
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                      )
                    ],
                  ),
                  SizedBox(height: 48),
                  Container(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Color.fromRGBO(255, 193, 7, 0.5)),
                      borderRadius: BorderRadius.circular(16)
                    ),
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Color.fromRGBO(255, 193, 7, 0.15)
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/check-2.svg',
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                  child: Text('Trở thành hội viên VIP G-Finance',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.58
                                    ),
                                  )
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Color.fromRGBO(255, 193, 7, 0.15)
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/check-2.svg',
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                  child: Text('Trở thành hội viên VIP G-Finance',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.58
                                    ),
                                  )
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Color.fromRGBO(255, 193, 7, 0.15)
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/check-2.svg',
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                  child: Text('Trở thành hội viên VIP G-Finance',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.58
                                    ),
                                  )
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Color.fromRGBO(255, 193, 7, 0.15)
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/check-2.svg',
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                  child: Text('Trở thành hội viên VIP G-Finance',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.58
                                    ),
                                  )
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Color.fromRGBO(255, 193, 7, 0.15)
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/check-2.svg',
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                  child: Text('Trở thành hội viên VIP G-Finance',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.58
                                    ),
                                  )
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              )
            ),
          ),
          bottomNavigationBar: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(width: 1, color: Color.fromRGBO(0, 0, 0, 0.1)))
            ),
            child: ButtonPrimary(
              title: 'Tiếp tục - Tổng cộng 10.00\$',
              background: ColorApp.colorYellow,
              event: () {},
              textSize: 16
            ),
          ),
        )
    );
  }

}