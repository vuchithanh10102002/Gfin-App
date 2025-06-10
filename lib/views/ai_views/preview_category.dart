import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import '../../app/routes.dart';
import '../../utils/colorApp.dart';
import 'package:get/get.dart';

import '../element/category_follow_item.dart';
import '../widgets/button_primary.dart';
import '../widgets/text_area_container.dart';
import '../widgets/text_input_container.dart';

class PreviewCategory extends StatefulWidget {
  @override
  _PreviewCategoryState createState() => _PreviewCategoryState();
}

class _PreviewCategoryState extends State<PreviewCategory> {
  List<Widget> items = List.generate(8, (index) => CategoryFollowItem(item: null,));


  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            centerTitle: true,
            backgroundColor: Colors.transparent,
            title: const Text(
              'Xem trước',
              style: TextStyle(
                color: ColorApp.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            leading: Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: SvgPicture.asset('assets/icons/back.svg'),
              ),
            ),
          ),
          body: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Danh sách mã cổ phiếu',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.5
                            ),
                          ),
                          SizedBox(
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
                                  // Get.toNamed(Routes.categoryEdit);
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
                        ],
                      ),
                      SizedBox(height: 16),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Mã CP/Sàn GD',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1,
                                color: ColorApp.textGrey2
                            ),
                          ),
                          Text(
                            'Giá hiện tại',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1,
                                color: ColorApp.textGrey2
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Container(
                        height: 376,
                        child: ListView.builder(
                          itemCount: 8,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.only(bottom: 8),
                              height: 40,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                      width: 60,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('MBB',
                                            style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                                height: 1,
                                                letterSpacing: 1.44
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(2),
                                                color: ColorApp.backgroundGrey3
                                            ),
                                            child: const Text('HOSE',
                                              style: TextStyle(
                                                  fontSize: 8,
                                                  height: 1,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: 0.16,
                                                  color: ColorApp.textGrey3
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                  ),
                                  Text(
                                    '22.6',
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.28,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 10,
                  color: Color.fromRGBO(118, 118, 128, 0.12),
                ),
                Container(
                  color: Colors.white,
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Thông tin danh mục',
                        style: TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            fontWeight: FontWeight.w600
                        ),
                      ),
                      SizedBox(height: 16),
                      const Text(
                        'Ảnh danh mục',
                        style: TextStyle(
                          color: ColorApp.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          height: 1.43,
                        ),
                      ),
                      SizedBox(height: 6),
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          color: ColorApp.backgroundPurple
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Stack(
                          clipBehavior: Clip.hardEdge,
                          children: [
                            // if(true)
                            //   Image.asset('assets/images/image.png'),
                            //   Positioned(
                            //       left: 0,
                            //       right: 0,
                            //       bottom: 0,
                            //       child: Container(
                            //         width: double.infinity,
                            //         height: 24,
                            //         color: Color.fromRGBO(152, 100, 255, 0.5),
                            //         child: SvgPicture.asset('assets/icons/camera.svg'),
                            //       )
                            //   ),

                            if(true)
                              Center(
                                child: SvgPicture.asset('assets/icons/camera-2.svg')
                              )
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                      TextInputContainer(
                        label: 'Tên danh mục',
                        textHint: 'Nhập tên danh mục',
                        requiredValue: false,
                        event: () {},
                        sizeLabel: 14,
                        borderColor: ColorApp.borderColor10,
                        colorLabel: ColorApp.textPrimary,
                        weightLabel: FontWeight.w600,
                        radius: 6,
                      ),
                      SizedBox(height: 16),
                      TextInputContainer(
                        label: 'Phí theo dõi',
                        textHint: 'Nhập phí theo dõi',
                        requiredValue: false,
                        event: () {},
                        sizeLabel: 14,
                        borderColor: ColorApp.borderColor10,
                        colorLabel: ColorApp.textPrimary,
                        weightLabel: FontWeight.w600,
                        radius: 6,
                      ),
                      const SizedBox(height: 16),
                      TextAreaContainer(
                        label: 'Mô tả',
                        textHint: 'Miêu tả về danh mục hoặc giới thiệu về kinh nghiệm của bạn',
                        requiredValue: false,
                        event: () {},
                        sizeLabel: 14,
                        borderColor: ColorApp.borderColor10,
                        colorLabel: ColorApp.textPrimary,
                        weightLabel: FontWeight.w600,
                      ),
                      const SizedBox(height: 19),
                      Container(
                        width: double.infinity,
                        child: ButtonPrimary(
                            title: 'Hoàn thành',
                            background: ColorApp.main,
                            event: () {},
                            radius: 12
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
    );
  }

}