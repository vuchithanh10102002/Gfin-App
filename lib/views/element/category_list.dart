import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_list_controller.dart';
import 'package:gfin/models/portfolio/portfolio.dart';
import 'package:gfin/utils/colorApp.dart';
import 'dart:math' as math;

import '../widgets/button_primary.dart';
import 'category_item.dart';

class CategoryList extends StatefulWidget {
  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  final ScrollController _scrollController = ScrollController();
  final CategoryListController controller = Get.put(CategoryListController());

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Kiểm tra nếu scroll đến gần cuối (còn 200 pixels)
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // Chỉ load more khi đã expand và không đang loading
      if (controller.isExpanded && !controller.isLoading) {
        controller.loadMore();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Danh sách danh mục'.toUpperCase(),
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.3
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Tab bar
          Obx(() => DefaultTabController(
              length: controller.tabItems.length,
              child: TabBar(
                tabAlignment: TabAlignment.start,
                onTap: controller.changeTab,
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.zero,
                labelColor: ColorApp.main,
                indicator: const UnderlineTabIndicator(
                  borderSide: BorderSide(color: ColorApp.main, width: 2),
                ),
                isScrollable: true,
                indicatorWeight: 2.0,
                tabs: _buildTabs(controller),
              )
          )),

          const SizedBox(height: 16),

          // Tab content with animation
          Obx(() => AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _buildTabContent(controller),
          )),
        ],
      ),
    );
  }

  List<Tab> _buildTabs(CategoryListController controller) {
    return List.generate(controller.tabItems.length, (index) {
      final item = controller.tabItems[index];
      final bool hasIcon = item['icon'] != null;

      return Tab(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                hasIcon ? SvgPicture.asset(
                  item['icon'],
                ) : const SizedBox(),
                hasIcon ? const SizedBox(width: 4) : const SizedBox(),
                Text(
                  item['title'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.43,
                    color: controller.currentIndex == index
                        ? ColorApp.main
                        : ColorApp.textGrey2,
                  ),
                )
              ],
            ),
          )
      );
    });
  }

  Widget _buildTabContent(CategoryListController controller) {
    // Loading state for initial load
    if (controller.isLoading && !controller.isCurrentTabLoaded) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    // Error state
    if (controller.error.isNotEmpty && !controller.hasData) {
      return Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              controller.error,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    // Empty state
    if (!controller.hasData && !controller.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Column(
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 48,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'Không có dữ liệu',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Obx(() {
          // Nếu chưa expand, hiển thị 6 phần tử đầu không scroll
          if (!controller.isExpanded) {
            final displayCount = math.min(6, controller.itemCount);
            return ListView.builder(
              itemCount: displayCount,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final data = controller.getItemData(index);
                Portfolio portFolio = Portfolio.fromMap(data);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: CategoryItem(
                    data: portFolio,
                  ),
                );
              },
            );
          }
          // Nếu đã expand, hiển thị tất cả với scroll và load more
          else {
            return SizedBox(
              height: 400,
              child: ListView.builder(
                controller: _scrollController, // Thêm scroll controller
                itemCount: controller.currentTabData.length +
                    (controller.isLoading ? 1 : 0), // +1 nếu đang loading
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  // Hiển thị loading indicator ở cuối list
                  if (index == controller.currentTabData.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    );
                  }

                  final data = controller.getItemData(index);
                  if (data == null) return const SizedBox.shrink();

                  Portfolio portFolio = Portfolio.fromMap(data);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: CategoryItem(
                      data: portFolio,
                    ),
                  );
                },
              ),
            );
          }
        }),

        // Show more/less button
        if (controller.canShowMore) ...[
          controller.isExpanded ? SizedBox(height: 16) : SizedBox(),
          SizedBox(
            height: 24,
            child: Row(
              children: [
                Expanded(
                    child: TextButton(
                        style: TextButton.styleFrom(
                            padding: EdgeInsets.zero
                        ),
                        onPressed: controller.toggleExpanded,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              controller.isExpanded ? 'Rút gọn' : 'Xem thêm',
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  height: 1,
                                  letterSpacing: -0.28
                              ),
                            ),
                            const SizedBox(width: 4),
                            Transform.rotate(
                              angle: controller.isExpanded ? math.pi : 0,
                              child: SvgPicture.asset(
                                'assets/icons/arrow-down-2.svg',
                              ),
                            ),
                          ],
                        )
                    )
                ),
              ],
            ),
          )
        ]

      ],
    );
  }
}