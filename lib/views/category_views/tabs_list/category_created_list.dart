import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_create_controller.dart';
import 'package:gfin/models/portfolio/portfolio.dart';
import 'package:gfin/views/element/category_created_item.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:get/get.dart';

import '../../../services/response/api_status.dart';
import '../../../utils/colorApp.dart';
import '../../element/category_follow_drop_item.dart';
import '../../element/category_follow_item.dart';
import '../../element/category_item.dart';

class CategoryCreatedList extends StatefulWidget {
  const CategoryCreatedList({super.key});

  @override
  _CategoryCreatedListState createState() => _CategoryCreatedListState();
}

class _CategoryCreatedListState extends State<CategoryCreatedList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  final PortfolioCreateController portfolioCreateController = Get.put(PortfolioCreateController(), permanent: true);

  late RxBool checkFollow = false.obs;
  late RxBool checkRating = false.obs;
  late RxBool checkProfit = false.obs;

  ScrollController? _scrollController;
  bool _isLoadingMore = false;
  bool _isExpanded = false;

  // Helper methods để access efficiency data
  List<dynamic> _getEfficiencyPortfolios() {
    final data = portfolioCreateController.efficiencyRes.value.data;
    if (data != null && data['portfolios'] != null) {
      return List<dynamic>.from(data['portfolios']);
    }
    return [];
  }

  int _getEfficiencyItemCount() {
    final portfolios = _getEfficiencyPortfolios();
    final hasMore = portfolioCreateController.efficiencyHasMore;
    final isLoading = portfolioCreateController.isLoadingMoreEfficiency;

    return portfolios.length + ((hasMore || isLoading) ? 1 : 0);
  }

  bool _isEfficiencyLoadingIndex(int index) {
    final portfolios = _getEfficiencyPortfolios();
    final hasMore = portfolioCreateController.efficiencyHasMore;
    final isLoading = portfolioCreateController.isLoadingMoreEfficiency;

    return index == portfolios.length && (hasMore || isLoading);
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _iconTurns = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _refreshPageData();
  }

  void _refreshPageData() {
    // portfolioCreateController.setCurrentIndex(0);

    portfolioCreateController.fetchPortfolioEfficiency(loadMore: false);

    portfolioCreateController.refreshCurrentTab();

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) async {
    if (portfolioCreateController.currentIndexValue == index) return;

    portfolioCreateController.setCurrentIndex(index);

    setState(() {
      _isLoadingMore = false;
    });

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
                hasIcon
                    ? SvgPicture.asset(
                  item['icon'],
                  width: 16,
                  color: isSelected ? ColorApp.main : ColorApp.textGrey2,
                )
                    : const SizedBox(),
                hasIcon ? const SizedBox(width: 4) : const SizedBox(),
                hasTitle
                    ? Text(
                  item['title'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.43,
                    color: isSelected ? ColorApp.main : ColorApp.textGrey2,
                  ),
                )
                    : const SizedBox()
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

      // Empty state
      if (data.isEmpty) {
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

      final itemCount = controller.currentItemCount;
      final scrollController = controller.currentScrollController;

      return ListView.separated(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: const EdgeInsets.only(bottom: 85),
        itemCount: itemCount,
        separatorBuilder: (context, index) => SizedBox(
          key: ValueKey('separator_$index'),
          height: 16,
        ),
        itemBuilder: (context, index) {
          // Loading more indicator
          // if (controller.isCurrentLoadingIndex(index)) {
          //   return Container(
          //     key: ValueKey('loading_$index'),
          //     padding: const EdgeInsets.all(16),
          //     alignment: Alignment.center,
          //     child: const CircularProgressIndicator(color: ColorApp.main),
          //   );
          // }

          if (index >= data.length) return const SizedBox.shrink();

          final item = data[index];
          if (item == null) return const SizedBox.shrink();

          return CategoryCreatedItem(
            key: ValueKey('item_${item['id'] ?? index}'),
            item: item,
          );
        },
      );
    });
  }

  Widget _buildEfficiencyList() {
    return Obx(() {
      final apiResponse = portfolioCreateController.efficiencyRes.value;

      // Loading state cho lần đầu
      final portfolios = _getEfficiencyPortfolios();
      if (apiResponse.status == Status.loading && portfolios.isEmpty) {
        return Container(
          height: 184,
          child: const Center(
            child: CircularProgressIndicator(color: ColorApp.main),
          ),
        );
      }

      // Error state
      if (apiResponse.status == Status.error) {
        return Container(
          height: 184,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Có lỗi xảy ra',
                  style: TextStyle(color: ColorApp.textGrey2),
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => portfolioCreateController.fetchPortfolioEfficiency(loadMore: false),
                  child: Text('Thử lại'),
                ),
              ],
            ),
          ),
        );
      }

      // Empty state
      if (portfolios.isEmpty) {
        return Container(
          height: 184,
          child: const Center(
            child: Text(
              'Không có dữ liệu hiệu suất',
              style: TextStyle(color: ColorApp.textGrey2),
            ),
          ),
        );
      }

      // List với load more
      return ListView.builder(
        controller: portfolioCreateController.efficiencyScrollController,
        padding: EdgeInsets.symmetric(horizontal: 16),
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: _getEfficiencyItemCount(),
        itemBuilder: (context, index) {
          // Check loading indicator
          if (_isEfficiencyLoadingIndex(index)) {
            return Container(
              padding: EdgeInsets.all(12),
              child: const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: ColorApp.main,
                    strokeWidth: 2,
                  ),
                ),
              ),
            );
          }

          // Render efficiency item
          final item = portfolios[index];

          return Container(
            padding: EdgeInsets.only(bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] ?? '',
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.28),
                        overflow: TextOverflow.ellipsis,
                      ),
                      RichText(
                        textAlign: TextAlign.left,
                        text: TextSpan(
                          children: [
                            const TextSpan(
                              text: '% Lãi BQ: ',
                              style: TextStyle(
                                  color: ColorApp.textGrey2,
                                  fontSize: 14,
                                  letterSpacing: -0.28,
                                  height: 1.43),
                            ),
                            TextSpan(
                              text: item['avg_profit_loss_txt'] ?? '0%',
                              style: TextStyle(
                                  color: (item['avg_profit_loss'] ?? 0) > 0
                                      ? ColorApp.textGreen
                                      : ColorApp.colorRed,
                                  fontSize: 14,
                                  letterSpacing: -0.28,
                                  height: 1.43),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      (item['total_followers'] ?? 0).toString(),
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.28),
                    ),
                    Text(
                      '+${item['new_followers_in_7_day'] ?? 0}/7d',
                      style: const TextStyle(
                          color: ColorApp.textGrey2,
                          fontSize: 14,
                          letterSpacing: -0.28,
                          height: 1.43),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      );
    });
  }

  double _calculateContentHeight(BuildContext context) {
    // Sử dụng MediaQuery để lấy screen height
    final screenHeight = MediaQuery.of(context).size.height;

    // Tính toán các component heights
    const tabBarHeight = 36.0;
    const sortHeaderHeight = 30.0;
    const spacingHeight = 2.0 + 4.0 + 80.0; // SizedBox heights

    // Ước tính height của AppBar, StatusBar, BottomNavigationBar, etc.
    final mediaQueryData = MediaQuery.of(context);
    final statusBarHeight = mediaQueryData.padding.top;
    final bottomPadding = mediaQueryData.padding.bottom;

    // Ước tính các component khác (AppBar, BottomNav, etc.) - có thể adjust
    const estimatedOtherComponents = 120.0;

    final availableHeight = screenHeight -
        statusBarHeight -
        bottomPadding -
        tabBarHeight -
        sortHeaderHeight -
        spacingHeight -
        estimatedOtherComponents;

    // Đảm bảo minimum height và maximum reasonable height
    return availableHeight.clamp(300.0, 600.0);
  }

  @override
  Widget build(BuildContext context) {
    final contentHeight = _calculateContentHeight(context);

    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12), color: Colors.white),
          child: Theme(
            data: Theme.of(context).copyWith(
              dividerColor: Colors.transparent,
              listTileTheme: const ListTileThemeData(
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 0,
                minLeadingWidth: 0,
                minVerticalPadding: 0,
                minTileHeight: 40,
                dense: true,
              ),
            ),
            child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: EdgeInsets.zero,
                collapsedBackgroundColor: Colors.transparent,
                backgroundColor: Colors.transparent,
                onExpansionChanged: (expanded) {
                  setState(() {
                    _isExpanded = expanded;
                  });
                  expanded ? _controller.forward() : _controller.reverse();

                  // Load data khi expand lần đầu
                  if (expanded && _getEfficiencyPortfolios().isEmpty) {
                    portfolioCreateController.fetchPortfolioEfficiency();
                  }
                },
                trailing: RotationTransition(
                  turns: _iconTurns,
                  child: SvgPicture.asset('assets/icons/arrow-down-2.svg',
                      width: 24),
                ),
                title: Row(
                  children: [
                    SvgPicture.asset('assets/icons/chart.svg'),
                    SizedBox(width: 8),
                    Text(
                      'Hiệu suất danh mục'.toUpperCase(),
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          height: 1.3),
                    )
                  ],
                ),
                children: [
                  SizedBox(height: 16),
                  // Summary stats
                  Obx(() {
                    final efficiencyData = portfolioCreateController.efficiencyRes.value.data;

                    return Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              width: 1.5, color: ColorApp.colorPurple)),
                      child: IntrinsicHeight(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      const Text('Tổng số followers',
                                          style: TextStyle(
                                              fontSize: 12,
                                              letterSpacing: -0.24,
                                              color: ColorApp.textGrey2)),
                                      const SizedBox(height: 2),
                                      Text(
                                          (efficiencyData?['total_followers'] ?? 0).toString(),
                                          style: const TextStyle(
                                              fontSize: 14,
                                              letterSpacing: -0.24,
                                              fontWeight: FontWeight.w600)),
                                    ],
                                  )),
                              const SizedBox(width: 12),
                              Container(
                                width: 1,
                                height: double.infinity,
                                color: ColorApp.borderColor5,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      const Text('Lãi/lỗ bình quân',
                                          style: TextStyle(
                                              fontSize: 12,
                                              letterSpacing: -0.24,
                                              color: ColorApp.textGrey2)),
                                      const SizedBox(height: 2),
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            (efficiencyData?['total_avg_profit_loss'] ?? 0) > 0
                                                ? 'assets/icons/arrow-up.svg'
                                                : 'assets/icons/arrow-down-7.svg',
                                            width: 12,
                                          ),
                                          const SizedBox(width: 2),
                                          Text(
                                            efficiencyData?['total_avg_profit_loss_txt'] ?? '0%',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                color: (efficiencyData?['total_avg_profit_loss'] ?? 0) > 0
                                                    ? ColorApp.textGreen
                                                    : ColorApp.colorRed,
                                                letterSpacing: -0.28,
                                                height: 1.43),
                                          ),
                                        ],
                                      )
                                    ],
                                  )),
                            ],
                          )),
                    );
                  }),
                  SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Danh mục',
                        style:
                        TextStyle(fontSize: 12, color: ColorApp.textGrey2),
                      ),
                      Text(
                        'Người theo dõi',
                        style:
                        TextStyle(fontSize: 12, color: ColorApp.textGrey2),
                      )
                    ],
                  ),
                  SizedBox(height: 8),
                  // Efficiency list với load more
                  SizedBox(
                    height: 184,
                    child: _buildEfficiencyList(),
                  ),
                ]),
          ),
        ),
        SizedBox(height: 20),
        Container(
          color: Colors.white,
          height: 36,
          child: Obx(() {
            return DefaultTabController(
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
            );
          }),
        ),
        const SizedBox(height: 2),
        Container(
          height: 30,
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                  () => GestureDetector(
                    onTap: () {
                      portfolioCreateController.checkRating.value = false;
                      portfolioCreateController.checkProfit.value = false;

                      if(portfolioCreateController.checkFollow.value) {
                        if(portfolioCreateController.sort.value == 'follower-desc') {
                          portfolioCreateController.sort.value = 'follower-asc';
                        } else if(portfolioCreateController.sort.value == 'follower-asc') {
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
                              color: portfolioCreateController.checkFollow.value ? ColorApp.main : ColorApp.textGrey2),
                        ),
                        SizedBox(width: 4),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/fillter-top.svg',
                              color: portfolioCreateController.sort.value == 'follower-asc' ? ColorApp.main : ColorApp.textGrey2,
                            ),
                            SizedBox(height: 2),
                            SvgPicture.asset(
                              'assets/icons/fillter-bottom.svg',
                              color: portfolioCreateController.sort.value == 'follower-desc' ? ColorApp.main : ColorApp.textGrey2,
                            )
                          ],
                        )
                      ],
                    ),
                  )
              ),
              Obx(
                  () => GestureDetector(
                    onTap: () {
                      portfolioCreateController.checkFollow.value = false;
                      portfolioCreateController.checkProfit.value = false;

                      if(portfolioCreateController.checkRating.value) {
                        if(portfolioCreateController.sort.value == 'rating-desc') {
                          portfolioCreateController.sort.value = 'rating-asc';
                        } else if(portfolioCreateController.sort.value == 'rating-asc') {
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
                              color: portfolioCreateController.checkRating.value ? ColorApp.main : ColorApp.textGrey2),
                        ),
                        SizedBox(width: 4),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/fillter-top.svg',
                              color: portfolioCreateController.sort.value == 'rating-asc' ? ColorApp.main : ColorApp.textGrey2,
                            ),
                            SizedBox(height: 2),
                            SvgPicture.asset(
                              'assets/icons/fillter-bottom.svg',
                              color: portfolioCreateController.sort.value == 'rating-desc' ? ColorApp.main : ColorApp.textGrey2,
                            )
                          ],
                        )
                      ],
                    ),
                  )
              ),
              Obx(
                  () => GestureDetector(
                    onTap: () {
                      portfolioCreateController.checkFollow.value = false;
                      portfolioCreateController.checkRating.value = false;

                      if(portfolioCreateController.checkProfit.value) {
                        if(portfolioCreateController.sort.value == 'profit-desc') {
                          portfolioCreateController.sort.value = 'profit-asc';
                        } else if(portfolioCreateController.sort.value == 'profit-asc') {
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
                              color: portfolioCreateController.checkProfit.value ? ColorApp.main : ColorApp.textGrey2),
                        ),
                        SizedBox(width: 4),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/fillter-top.svg',
                              color: portfolioCreateController.sort.value == 'profit-asc' ? ColorApp.main : ColorApp.textGrey2,
                            ),
                            SizedBox(height: 2),
                            SvgPicture.asset(
                              'assets/icons/fillter-bottom.svg',
                              color: portfolioCreateController.sort.value == 'profit-desc' ? ColorApp.main : ColorApp.textGrey2,
                            )
                          ],
                        )
                      ],
                    ),
                  )
              )
            ],
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: contentHeight,
          child: buildTabViews(),
        ),
      ],
    );
  }
}