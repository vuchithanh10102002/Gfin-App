import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/g_controllers/thunhap_detail_controller.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:gfin/utils/colorApp.dart';
import 'dart:math' as math;

import '../../../controllers/g_controllers/qlthunhap_controller.dart';

class ThunhapDetail extends StatefulWidget {
  const ThunhapDetail({super.key});

  @override
  _ThunhapDetailState createState() => _ThunhapDetailState();
}

class _ThunhapDetailState extends State<ThunhapDetail> {
  final ThunhapDetailController controller = Get.put(ThunhapDetailController());
  final ScrollController scrollController = ScrollController();
  final List<String> yearsList = [];
  String? selectedValue;
  String? selectedPortfolio;
  bool isDropdownOpened = false;
  bool isDropdownOpened2 = false;
  bool checkFirst = true;
  final QLThuNhapController qlThuNhapController = Get.find<QLThuNhapController>();

  @override
  void initState() {
    super.initState();
    // Tạo danh sách năm từ năm hiện tại trở về 5 năm trước
    final currentYear = DateTime.now().year;
    for (int i = 0; i < 6; i++) {
      yearsList.add((currentYear - i).toString());
    }
    selectedValue = currentYear.toString();
    if(checkFirst) {
      selectedPortfolio = qlThuNhapController.optionPortfolioRes.value.data?[0]['id'];
    }

    controller.fetchIncomeDetail(selectedValue!, selectedPortfolio!);
    
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!controller.isLoadingMore.value && controller.hasMoreData.value) {
      final double maxScroll = scrollController.position.maxScrollExtent;
      final double currentScroll = scrollController.position.pixels;
      final double delta = maxScroll * 0.8;

      if (currentScroll >= delta) {
        controller.fetchIncomeDetail(selectedValue!, selectedPortfolio!,
            isLoadMore: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;

    return ScreenContainer(
        bg_color: Colors.white,
        padding: 15,
        title: 'Chi tiết thu nhập',
        widget: Container(
          height: bodyHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              const Text(
                'Thời gian',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.71,
                    letterSpacing: -0.2,
                    color: ColorApp.colorGrey2),
              ),
              const SizedBox(height: 6),
              DropdownButton2<String>(
                isExpanded: true,
                hint: const Text('Chọn năm',
                    style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                underline: SizedBox(),
                items: yearsList.map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text('Năm $item'),
                  );
                }).toList(),
                value: selectedValue,
                customButton: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border:
                        Border.all(color: ColorApp.borderColor8, width: 1.5),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        selectedValue != null
                            ? 'Năm ${selectedValue}'
                            : 'Chọn năm',
                        style: const TextStyle(
                            fontSize: 16, color: Color(0xFF333333)),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 1.5,
                            height: 16,
                            color: ColorApp.borderColor8,
                          ),
                          SizedBox(width: 8),
                          TweenAnimationBuilder(
                            duration: const Duration(milliseconds: 200),
                            tween: Tween<double>(
                              begin: 0,
                              end: isDropdownOpened ? math.pi : 0,
                            ),
                            builder: (context, angle, child) {
                              return Transform.rotate(
                                angle: angle,
                                child:
                                    SvgPicture.asset('assets/icons/down-2.svg'),
                              );
                            },
                          )
                        ],
                      )
                    ],
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                  // Reset data và gọi API với năm mới
                  controller.resetPagination();
                  controller.fetchIncomeDetail(value!, selectedPortfolio!);
                },
                onMenuStateChange: (isOpen) {
                  setState(() {
                    isDropdownOpened = isOpen;
                  });
                },
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Danh mục',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.71,
                  letterSpacing: -0.2,
                  color: ColorApp.colorGrey2),
              ),
              DropdownButton2<String>(
                isExpanded: true,
                hint: const Text('Chọn danh mục',
                    style: TextStyle(fontSize: 14, color: Color(0xFF333333))),
                underline: SizedBox(),
                items: qlThuNhapController.optionPortfolioRes.value.data?.map((item) {
                  return DropdownMenuItem<String>(
                    value: item['id'],
                    child: Text(item["title"]),
                  );
                }).toList(),
                value: selectedPortfolio,
                buttonStyleData: ButtonStyleData(
                  height: 46,
                  width: MediaQuery.of(context).size.width,
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                        color: ColorApp.borderColor8, width: 1.5),
                    color: Colors.white,
                  ),
                ),
                iconStyleData: IconStyleData(
                  icon: Row(
                    children: [
                      Container(
                        width: 1.5,
                        height: 16,
                        color: ColorApp.borderColor8,
                      ),
                      SizedBox(width: 8),
                      TweenAnimationBuilder(
                        duration: const Duration(milliseconds: 200),
                        tween: Tween<double>(
                          begin: 0,
                          end: isDropdownOpened2 ? math.pi : 0,
                        ),
                        builder: (context, angle, child) {
                          return Transform.rotate(
                            angle: angle,
                            child:
                            SvgPicture.asset('assets/icons/down-2.svg'),
                          );
                        },
                      )
                    ],
                  )
                ),
                onChanged: (value) {
                  setState(() {
                    selectedPortfolio = value;
                  });
                  // Reset data và gọi API với năm mới
                  controller.resetPagination();
                  controller.fetchIncomeDetail(selectedValue!, selectedPortfolio!);
                },
                onMenuStateChange: (isOpen) {
                  setState(() {
                    isDropdownOpened2 = isOpen;
                  });
                },
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Thời gian',
                    style: TextStyle(
                        fontSize: 12, height: 1, color: ColorApp.textGrey3),
                  ),
                  Text(
                    'Số tiền',
                    style: TextStyle(
                        fontSize: 12, height: 1, color: ColorApp.textGrey3),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Obx(() {
                  // Hiển thị loading chỉ khi đang load lần đầu
                  if (controller.isFirstLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Trường hợp không có dữ liệu
                  if (controller.incomeDetails.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.hourglass_empty,
                            size: 40,
                            color: ColorApp.textGrey2,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Không có dữ liệu',
                            style: TextStyle(
                                fontSize: 14,
                                color: ColorApp.textGrey2,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: scrollController,
                    itemCount: controller.incomeDetails.length,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = controller.incomeDetails[index];

                      Widget listItem = Container(
                        padding: EdgeInsets.only(bottom: 12, top: 12),
                        decoration: const BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    width: 1, color: ColorApp.borderColor14))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item['time'] ?? '',
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.28,
                                  color: ColorApp.textBlue),
                            ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: item['amount'] ?? '',
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        height: 1.43,
                                        color: ColorApp.textGreen),
                                  ),
                                  const TextSpan(
                                    text: 'đ',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      height: 1.43,
                                      color: ColorApp.textGreen,
                                      decoration: TextDecoration.underline,
                                      decorationColor: ColorApp.textGreen,
                                      decorationThickness: 1.0,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      );

                      if (index == controller.incomeDetails.length - 1 &&
                          controller.isLoadingMore.value) {
                        return Column(
                          children: [
                            listItem,
                            const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Center(child: CircularProgressIndicator()),
                            ),
                          ],
                        );
                      }

                      return listItem;
                    },
                  );
                }),
              )
            ],
          ),
        ));
  }
}
