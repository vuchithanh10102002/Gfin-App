import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/ai_controllers/category_create_controller.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_create_controller.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_follow_controller.dart';
import 'package:gfin/controllers/home_controllers/category_views/sort_controller.dart';
import 'package:gfin/views/element/popup_select_user.dart';

import '../../utils/colorApp.dart';
import '../widgets/button_primary.dart';

class SidebarFilter extends StatefulWidget {
  final Function(Map<String, dynamic>)? onFilterChanged;
  final List<Map<String, dynamic>>? ownersList;

  const SidebarFilter({
    super.key,
    this.onFilterChanged,
    this.ownersList,
  });

  @override
  _SidebarFilterState createState() => _SidebarFilterState();
}

class _SidebarFilterState extends State<SidebarFilter> {
  final SortController sortController = Get.put(SortController());
  final PortfolioCreateController portfolioCreateController = Get.find<PortfolioCreateController>();
  final PortfolioFollowController portfolioFollowController = Get.put(PortfolioFollowController());

  bool isDropdownOpened = false;

  void _showPopupSelect() {
    showDialog(
      context: context,
      builder: (context) => PopupSelectUser(),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
        clipBehavior: Clip.none,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.fromLTRB(0, 85, 0, 70),
                color: Colors.white,
                child: Column(
                  children: [
                    // Status Filter
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                          )
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Trạng thái',
                            style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                color: ColorApp.textGrey4
                            ),
                          ),
                          const SizedBox(height: 12),
                          Obx(
                              () => Column(
                                  children: List.generate((sortController.filterStatus.value.length / 2).ceil(), (rowIndex) {
                                    return Row(
                                      children: List.generate(2, (colIndex) {
                                        int boxIndex = rowIndex * 2 + colIndex;
                                        if (boxIndex >= sortController.filterStatus.value.length) return Expanded(flex: 1, child: SizedBox());
                                        return Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                              child: Stack(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () => sortController.toggleActiveStatus(boxIndex),
                                                    child: Container(
                                                      padding: EdgeInsets.all(8),
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                          color: sortController.filterStatus.value[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                          borderRadius: BorderRadius.circular(4),
                                                          border: Border.all(
                                                              width: 1,
                                                              color: sortController.filterStatus.value[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                          )
                                                      ),
                                                      child: Text(
                                                        sortController.filterStatus.value[boxIndex]['title'],
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            height: 1.3,
                                                            color: sortController.filterStatus.value[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  if (sortController.filterStatus.value[boxIndex]['status'])
                                                    Positioned(
                                                      top: 0,
                                                      left: 2,
                                                      child: SvgPicture.asset('assets/icons/check.svg'),
                                                    ),
                                                ],
                                              ),
                                            )
                                        );
                                      }),
                                    );
                                  })
                              )
                          ),
                        ],
                      ),
                    ),
                    // Follower Filter
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                          )
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Người theo dõi',
                            style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                color: ColorApp.textGrey4
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                  child: TextField(
                                    controller: sortController.minFollowerController,
                                    keyboardType: TextInputType.number,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.43
                                    ),
                                    decoration: InputDecoration(
                                        labelText: 'Tối thiểu',
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(4),
                                            borderSide: const BorderSide(color: ColorApp.borderColor7, width: 1)
                                        ),
                                        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                        focusedBorder: const OutlineInputBorder(
                                            borderSide: BorderSide(color: ColorApp.main, width: 1)
                                        )
                                    ),
                                    onChanged: (value) {
                                      sortController.updateMinFollowerRange(value);
                                    },
                                  )
                              ),
                              SizedBox(width: 8),
                              Container(
                                width: 8,
                                height: 2,
                                color: ColorApp.borderColor7,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                  child: TextField(
                                    controller: sortController.maxFollowerController,
                                    keyboardType: TextInputType.number,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.43
                                    ),
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    decoration: InputDecoration(
                                        labelText: 'Tối đa',
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(4),
                                            borderSide: const BorderSide(color: ColorApp.borderColor7, width: 1)
                                        ),
                                        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                        focusedBorder: const OutlineInputBorder(
                                            borderSide: BorderSide(color: ColorApp.main, width: 1)
                                        )
                                    ),
                                    onChanged: (value) {
                                      sortController.updateMaxFollowerRange(value);
                                    },
                                  )
                              )
                            ],
                          ),
                          SizedBox(height: 8),
                          Obx(
                              () => Column(
                                  children: List.generate((sortController.filterFollower.value.length / 2).ceil(), (rowIndex) {
                                    return Row(
                                      children: List.generate(2, (colIndex) {
                                        int boxIndex = rowIndex * 2 + colIndex;
                                        if (boxIndex >= sortController.filterFollower.value.length) return Expanded(flex: 1, child: SizedBox());
                                        return Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                              child: Stack(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () => sortController.toggleActiveFollower(boxIndex),
                                                    child: Container(
                                                      padding: EdgeInsets.all(8),
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                          color: sortController.filterFollower.value[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                          borderRadius: BorderRadius.circular(4),
                                                          border: Border.all(
                                                              width: 1,
                                                              color: sortController.filterFollower.value[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                          )
                                                      ),
                                                      child: Text(
                                                        sortController.filterFollower.value[boxIndex]['title'],
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            height: 1.3,
                                                            color: sortController.filterFollower.value[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  if (sortController.filterFollower.value[boxIndex]['status'])
                                                    Positioned(
                                                      top: 0,
                                                      left: 2,
                                                      child: SvgPicture.asset('assets/icons/check.svg'),
                                                    ),
                                                ],
                                              ),
                                            )
                                        );
                                      }),
                                    );
                                  })
                              )
                          ),
                        ],
                      ),
                    ),
                    // Rating Filter
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                          )
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Đánh giá',
                            style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                color: ColorApp.textGrey4
                            ),
                          ),
                          const SizedBox(height: 12),
                          Obx(
                              () => Column(
                                  children: List.generate((sortController.filterRate.value.length / 2).ceil(), (rowIndex) {
                                    return Row(
                                      children: List.generate(2, (colIndex) {
                                        int boxIndex = rowIndex * 2 + colIndex;
                                        if (boxIndex >= sortController.filterRate.value.length) return Expanded(flex: 1, child: SizedBox());
                                        return Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                              child: Stack(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () => sortController.toggleActiveRate(boxIndex),
                                                    child: Container(
                                                      padding: EdgeInsets.all(8),
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                          color: sortController.filterRate.value[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                          borderRadius: BorderRadius.circular(4),
                                                          border: Border.all(
                                                              width: 1,
                                                              color: sortController.filterRate.value[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                          )
                                                      ),
                                                      child: Text(
                                                        sortController.filterRate.value[boxIndex]['title'],
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            height: 1.3,
                                                            color: sortController.filterRate.value[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  if (sortController.filterRate.value[boxIndex]['status'])
                                                    Positioned(
                                                      top: 0,
                                                      left: 2,
                                                      child: SvgPicture.asset('assets/icons/check.svg'),
                                                    ),
                                                ],
                                              ),
                                            )
                                        );
                                      }),
                                    );
                                  })
                              )
                          ),
                        ],
                      ),
                    ),
                    // Profit Filter
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                          border: Border(
                              bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                          )
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Lợi nhuận',
                            style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                color: ColorApp.textGrey4
                            ),
                          ),
                          const SizedBox(height: 12),
                          Obx(
                              () => Column(
                                  children: List.generate((sortController.filterProfit.value.length / 2).ceil(), (rowIndex) {
                                    return Row(
                                      children: List.generate(2, (colIndex) {
                                        int boxIndex = rowIndex * 2 + colIndex;
                                        if (boxIndex >= sortController.filterProfit.value.length) return Expanded(flex: 1, child: SizedBox());
                                        return Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 8, 8),
                                              child: Stack(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () => sortController.toggleActiveProfit(boxIndex),
                                                    child: Container(
                                                      padding: EdgeInsets.all(8),
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                          color: sortController.filterProfit.value[boxIndex]['status'] ? ColorApp.backgroundPurple : ColorApp.backgroundGrey9,
                                                          borderRadius: BorderRadius.circular(4),
                                                          border: Border.all(
                                                              width: 1,
                                                              color: sortController.filterProfit.value[boxIndex]['status'] ? ColorApp.main : ColorApp.backgroundGrey9
                                                          )
                                                      ),
                                                      child: Text(
                                                        sortController.filterProfit.value[boxIndex]['title'],
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            height: 1.3,
                                                            color: sortController.filterProfit.value[boxIndex]['status'] ? ColorApp.main : ColorApp.textPrimary
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  if (sortController.filterProfit.value[boxIndex]['status'])
                                                    Positioned(
                                                      top: 0,
                                                      left: 2,
                                                      child: SvgPicture.asset('assets/icons/check.svg'),
                                                    ),
                                                ],
                                              ),
                                            )
                                        );
                                      }),
                                    );
                                  })
                              )
                          ),
                        ],
                      ),
                    ),
                    // Owner Filter
                    Obx(
                        () => Visibility(
                          visible: portfolioCreateController.checkTabFollow.value,
                          child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(16),
                              decoration: const BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                                  )
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Chủ danh mục',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        color: ColorApp.textGrey4
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  GestureDetector(
                                    onTap: _showPopupSelect,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 16),
                                      height: 44,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(color: ColorApp.borderColor7),
                                        color: Colors.white,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          const Text(
                                            'Chọn --',
                                            style: TextStyle(fontSize: 16, color: Color(0xFF333333)),
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset('assets/icons/select-up.svg', color: isDropdownOpened ? ColorApp.iconColor3 : ColorApp.iconColor2,),
                                              SizedBox(height: 2),
                                              SvgPicture.asset('assets/icons/select-down.svg', color: isDropdownOpened ? ColorApp.iconColor2 : ColorApp.iconColor3),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 5,),

                                  Obx(
                                          () {
                                        return Wrap(
                                          spacing: 5,
                                          children: sortController.selectedUserTitles.value.map((e) {
                                            return Container(
                                              padding: EdgeInsets.symmetric(vertical: 3, horizontal: 5),
                                              decoration: const BoxDecoration(
                                                  borderRadius: BorderRadius.all(Radius.circular(10)),
                                                  color: ColorApp.main
                                              ),
                                              child: Text(e, style: TextStyle(fontSize: 8, color: Colors.white),),
                                            );
                                          }).toList(),
                                        );
                                      }
                                  )
                                ],
                              ),
                            )
                        )
                    ),
                    const SizedBox(height: 70),
                  ],
                ),
              ),
            ),
            // Header
            Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                    padding: EdgeInsets.fromLTRB(16, 48, 16, 12),
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(
                            bottom: BorderSide(width: 1, color: ColorApp.borderColor6)
                        )
                    ),
                    child: const Text(
                      'Bộ lọc danh mục',
                      style: TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600),
                    )
                )
            ),
            // Footer buttons
            Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(
                            top: BorderSide(width: 1, color: ColorApp.borderColor6)
                        )
                    ),
                    child: Row(
                      children: [
                        Expanded(
                            flex: 1,
                            child: TextButton(
                              onPressed: sortController.resetFilters,
                              child: const Text('Đặt lại',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    height: 1,
                                    letterSpacing: -0.28
                                ),
                              ),
                            )
                        ),
                        SizedBox(width: 16),
                        Expanded(
                            flex: 1,
                            child: ButtonPrimary(
                              event: () {
                                sortController.applyFilters();
                                if(portfolioCreateController.checkTabFollow.value) {
                                  portfolioFollowController.changeSort();
                                  print('alooo');
                                } else {
                                  portfolioCreateController.changeSort();
                                  print('vvvvvvvvvvvvv');
                                }
                                Get.back();
                              },
                              title: 'Áp dụng',
                              height: 40,
                            )
                        )
                      ],
                    )
                )
            )
          ],
        )
    );
  }
}