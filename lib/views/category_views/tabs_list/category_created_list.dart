import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_create_controller.dart';
import 'package:gfin/views/category_views/category_view_items/efficiency_portfolio.dart';
import 'package:gfin/views/element/category_created_item.dart';
import 'package:get/get.dart';

import '../../../services/response/api_status.dart';
import '../../../utils/colorApp.dart';

class CategoryCreatedList extends StatefulWidget {
  const CategoryCreatedList({super.key});

  @override
  _CategoryCreatedListState createState() => _CategoryCreatedListState();
}

class _CategoryCreatedListState extends State<CategoryCreatedList>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  final PortfolioCreateController portfolioCreateController = Get.put(
      PortfolioCreateController(),
      permanent: true
  );

  bool _hasInitialized = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    if (!_hasInitialized) {
      _hasInitialized = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _refreshPageData();
      });
    }
  }

  @override
  void dispose() {
    print('CategoryCreatedList dispose');
    super.dispose();
  }

  void _refreshPageData() {
    if (!portfolioCreateController.isInitialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        portfolioCreateController.refreshCurrentTab();
      });
    }
  }

  double _calculateContentHeight(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    const tabBarHeight = 36.0;
    const sortHeaderHeight = 30.0;
    const spacingHeight = 2.0 + 4.0 + 80.0;

    final mediaQueryData = MediaQuery.of(context);
    final statusBarHeight = mediaQueryData.padding.top;
    final bottomPadding = mediaQueryData.padding.bottom;
    const estimatedOtherComponents = 120.0;

    final availableHeight = screenHeight -
        statusBarHeight -
        bottomPadding -
        tabBarHeight -
        sortHeaderHeight -
        spacingHeight -
        estimatedOtherComponents;

    return availableHeight.clamp(300.0, 600.0);
  }

  void _onTabTapped(int index) {
    if (portfolioCreateController.currentIndexValue == index) return;

    portfolioCreateController.setCurrentIndex(index);
    _scrollToTop();
  }

  void _scrollToTop() {
    final currentController = portfolioCreateController.currentScrollController;
    if (currentController?.hasClients == true) {
      currentController!.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  List<Tab> buildTabs() {
    return List.generate(portfolioCreateController.tabItems.length, (index) {
      final item = portfolioCreateController.tabItems[index];
      final bool hasIcon = item['icon'] != null;
      final bool hasTitle = item['title'] != null;

      return Tab(
        child: Obx(() {
          final isSelected = portfolioCreateController.currentIndexValue == index;

          return Container(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: hasIcon ? 16 : 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (hasIcon) ...[
                  SvgPicture.asset(
                    item['icon'],
                    width: 16,
                    color: isSelected ? ColorApp.main : ColorApp.textGrey2,
                  ),
                  const SizedBox(width: 4),
                ],
                if (hasTitle)
                  Text(
                    item['title'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.43,
                      color: isSelected ? ColorApp.main : ColorApp.textGrey2,
                    ),
                  ),
              ],
            ),
          );
        }),
      );
    });
  }

  Widget buildTabViews() {
    return Obx(() {
      if (!mounted) return const SizedBox.shrink();

      final controller = portfolioCreateController;
      final apiResponse = controller.currentTabApiResponse;
      final data = controller.currentTabData;

      if (apiResponse.status == Status.loading && data.isEmpty) {
        return const SizedBox(
          height: 200,
          child: Center(
            child: CircularProgressIndicator(color: ColorApp.main),
          ),
        );
      }

      if (data.isEmpty && apiResponse.status != Status.loading) {
        return const SizedBox(
          height: 200,
          child: Center(
            child: Text(
              'Không có dữ liệu',
              style: TextStyle(
                fontSize: 16,
                color: ColorApp.textGrey2,
              ),
            ),
          ),
        );
      }

      if (apiResponse.status == Status.error) {
        return SizedBox(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Đã có lỗi xảy ra',
                  style: TextStyle(
                    fontSize: 16,
                    color: ColorApp.textGrey2,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => controller.refreshCurrentTab(),
                  child: const Text('Thử lại'),
                ),
              ],
            ),
          ),
        );
      }

      // Tạo ScrollController mới cho ListView này thay vì dùng từ controller
      final scrollController = controller.currentScrollController;

      return NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollInfo) {
          // Handle scroll events manually thay vì dùng controller listener
          if (scrollInfo is ScrollUpdateNotification) {
            final metrics = scrollInfo.metrics;
            if (metrics.pixels >= metrics.maxScrollExtent - 200) {
              if (!controller.isLoadingMore && controller.hasMoreData) {
                controller.loadMoreCurrentTab();
              }
            }
          }
          return true;
        },
        child: ListView.separated(
          controller: scrollController, // Vẫn dùng controller để scroll programmatically
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.only(bottom: 85),
          itemCount: data.length + (controller.hasMoreData ? 1 : 0),
          separatorBuilder: (context, index) {
            if (index >= data.length) return const SizedBox.shrink();
            return SizedBox(
              key: ValueKey('separator_$index'),
              height: 16,
            );
          },
          itemBuilder: (context, index) {
            if (index >= data.length) {
              if (controller.isLoadingMore) {
                return Container(
                  key: const ValueKey('loading_more'),
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.center,
                  child: const CircularProgressIndicator(color: ColorApp.main),
                );
              } else if (controller.hasMoreData) {
                Future.microtask(() {
                  if (mounted && !controller.isLoadingMore) {
                    controller.loadMoreCurrentTab();
                  }
                });
                return const SizedBox.shrink();
              } else {
                return const SizedBox.shrink();
              }
            }

            final item = data[index];
            if (item == null) return const SizedBox.shrink();

            return CategoryCreatedItem(
              key: ValueKey('item_${item['id'] ?? index}'),
              item: item,
            );
          },
        ),
      );
    });
  }

  Widget buildSortHeader() {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Followers sort
          Obx(() => GestureDetector(
            onTap: () {
              portfolioCreateController.checkRating.value = false;
              portfolioCreateController.checkProfit.value = false;

              if (portfolioCreateController.checkFollow.value) {
                if (portfolioCreateController.sort.value == 'follower-desc') {
                  portfolioCreateController.sort.value = 'follower-asc';
                } else if (portfolioCreateController.sort.value == 'follower-asc') {
                  portfolioCreateController.sort.value = 'follower-desc';
                }
              } else {
                portfolioCreateController.sort.value = 'follower-desc';
              }

              portfolioCreateController.checkFollow.value = true;
              portfolioCreateController.changeSort();
            },
            child: Row(
              children: [
                Text(
                  'No. followers',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.16,
                    fontWeight: FontWeight.w500,
                    color: portfolioCreateController.checkFollow.value
                        ? ColorApp.main
                        : ColorApp.textGrey2,
                  ),
                ),
                const SizedBox(width: 4),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/fillter-top.svg',
                      color: portfolioCreateController.sort.value == 'follower-asc'
                          ? ColorApp.main
                          : ColorApp.textGrey2,
                    ),
                    const SizedBox(height: 2),
                    SvgPicture.asset(
                      'assets/icons/fillter-bottom.svg',
                      color: portfolioCreateController.sort.value == 'follower-desc'
                          ? ColorApp.main
                          : ColorApp.textGrey2,
                    )
                  ],
                )
              ],
            ),
          )),

          // Rating sort
          Obx(() => GestureDetector(
            onTap: () {
              portfolioCreateController.checkFollow.value = false;
              portfolioCreateController.checkProfit.value = false;

              if (portfolioCreateController.checkRating.value) {
                if (portfolioCreateController.sort.value == 'rating-desc') {
                  portfolioCreateController.sort.value = 'rating-asc';
                } else if (portfolioCreateController.sort.value == 'rating-asc') {
                  portfolioCreateController.sort.value = 'rating-desc';
                }
              } else {
                portfolioCreateController.sort.value = 'rating-desc';
              }

              portfolioCreateController.checkRating.value = true;
              portfolioCreateController.changeSort();
            },
            child: Row(
              children: [
                Text(
                  'Rating',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.16,
                    fontWeight: FontWeight.w500,
                    color: portfolioCreateController.checkRating.value
                        ? ColorApp.main
                        : ColorApp.textGrey2,
                  ),
                ),
                const SizedBox(width: 4),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/fillter-top.svg',
                      color: portfolioCreateController.sort.value == 'rating-asc'
                          ? ColorApp.main
                          : ColorApp.textGrey2,
                    ),
                    const SizedBox(height: 2),
                    SvgPicture.asset(
                      'assets/icons/fillter-bottom.svg',
                      color: portfolioCreateController.sort.value == 'rating-desc'
                          ? ColorApp.main
                          : ColorApp.textGrey2,
                    )
                  ],
                )
              ],
            ),
          )),

          // Profit sort
          Obx(() => GestureDetector(
            onTap: () {
              portfolioCreateController.checkFollow.value = false;
              portfolioCreateController.checkRating.value = false;

              if (portfolioCreateController.checkProfit.value) {
                if (portfolioCreateController.sort.value == 'profit-desc') {
                  portfolioCreateController.sort.value = 'profit-asc';
                } else if (portfolioCreateController.sort.value == 'profit-asc') {
                  portfolioCreateController.sort.value = 'profit-desc';
                }
              } else {
                portfolioCreateController.sort.value = 'profit-desc';
              }

              portfolioCreateController.checkProfit.value = true;
              portfolioCreateController.changeSort();
            },
            child: Row(
              children: [
                Text(
                  '% lợi nhuận',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.16,
                    fontWeight: FontWeight.w500,
                    color: portfolioCreateController.checkProfit.value
                        ? ColorApp.main
                        : ColorApp.textGrey2,
                  ),
                ),
                const SizedBox(width: 4),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/fillter-top.svg',
                      color: portfolioCreateController.sort.value == 'profit-asc'
                          ? ColorApp.main
                          : ColorApp.textGrey2,
                    ),
                    const SizedBox(height: 2),
                    SvgPicture.asset(
                      'assets/icons/fillter-bottom.svg',
                      color: portfolioCreateController.sort.value == 'profit-desc'
                          ? ColorApp.main
                          : ColorApp.textGrey2,
                    )
                  ],
                )
              ],
            ),
          )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final contentHeight = _calculateContentHeight(context);

    return Column(
      children: [
        const EfficiencyPortfolio(),
        const SizedBox(height: 20),
        Container(
          color: Colors.white,
          height: 36,
          child: DefaultTabController(
            length: portfolioCreateController.tabItems.length,
            initialIndex: portfolioCreateController.currentIndexValue,
            child: TabBar(
              tabAlignment: TabAlignment.start,
              onTap: _onTabTapped,
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.zero,
              labelColor: ColorApp.main,
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(color: ColorApp.main, width: 2),
              ),
              isScrollable: true,
              indicatorWeight: 2.0,
              tabs: buildTabs(),
            ),
          ),
        ),
        const SizedBox(height: 2),
        buildSortHeader(),
        const SizedBox(height: 4),
        SizedBox(
          height: contentHeight,
          child: buildTabViews(),
        ),
      ],
    );
  }
}