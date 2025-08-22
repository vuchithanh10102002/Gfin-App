import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_follow_controller.dart';
import 'package:gfin/models/portfolio/portfolio.dart';
import 'package:gfin/views/element/category_created_item.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:get/get.dart';

import '../../../services/response/api_status.dart';
import '../../../utils/colorApp.dart';
import '../../element/category_follow_drop_item.dart';
import '../../element/category_item.dart';

class CategoryFollowList extends StatefulWidget {
  const CategoryFollowList({super.key});

  @override
  State<CategoryFollowList> createState() => _CategoryFollowListState();
}

class _CategoryFollowListState extends State<CategoryFollowList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _iconTurns;
  late final PortfolioFollowController _portfolioController = Get.put(PortfolioFollowController());

  int _currentTabIndex = 0;
  ScrollController? _scrollController;
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _initScrollController();
  }

  void _initializeControllers() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _iconTurns = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _portfolioController.initData();
  }

  void _initScrollController() {
    _scrollController = ScrollController();
    _scrollController!.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController?.removeListener(_scrollListener);
    _scrollController?.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (!mounted ||
        _scrollController == null ||
        !_scrollController!.hasClients ||
        _isLoadingMore) return;

    final position = _scrollController!.position;
    final shouldLoadMore = position.pixels >= position.maxScrollExtent - 200;

    if (shouldLoadMore &&
        _portfolioController.hasMoreData &&
        !_portfolioController.isLoadingMore) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_isLoadingMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      await _portfolioController.loadMoreCurrentTab();
    } catch (e) {
      debugPrint('Error loading more data: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingMore = false;
        });
      }
    }
  }

  void _onTabTapped(int index) {
    if (_currentTabIndex == index) return;

    _portfolioController.setCurrentIndex(index);
    setState(() {
      _currentTabIndex = index;
      _isLoadingMore = false;
    });
    _scrollToTop();
  }

  void _scrollToTop() {
    if (_scrollController?.hasClients == true) {
      _scrollController!.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  List<Tab> _buildTabs() {
    if (_portfolioController.tabItems.isEmpty) return [];

    return _portfolioController.tabItems.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final isSelected = _currentTabIndex == index;

      return Tab(
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: 8,
            horizontal: item['icon'] != null ? 16 : 12,
          ),
          child: _buildTabContent(item, isSelected),
        ),
      );
    }).toList();
  }

  Widget _buildTabContent(Map<String, dynamic> item, bool isSelected) {
    final color = isSelected ? ColorApp.main : ColorApp.textGrey2;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (item['icon'] != null) ...[
          SvgPicture.asset(
            item['icon'],
            width: 16,
            color: color,
          ),
          const SizedBox(width: 4),
        ],
        if (item['title'] != null)
          Text(
            item['title'],
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.43,
              color: color,
            ),
          ),
      ],
    );
  }

  Widget _buildTabViews() {
    return Obx(() {
      if (!mounted) return const SizedBox.shrink();

      final apiResponse = _portfolioController.currentTabApiResponse;
      final data = _portfolioController.currentTabData;

      // Loading state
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

      final canLoadMore = data.length >= 5 && _portfolioController.hasMoreData;

      return RefreshIndicator(
        onRefresh: () => _portfolioController.refreshCurrentTab(),
        child: ListView.separated(
          key: ValueKey('tab_${_currentTabIndex}_list'),
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.only(bottom: 100),
          itemCount: data.length + (canLoadMore && _isLoadingMore ? 1 : 0),
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            // Loading more indicator
            if (index >= data.length) {
              return Container(
                key: const ValueKey('loading_indicator'),
                padding: const EdgeInsets.all(16),
                alignment: Alignment.center,
                child: const CircularProgressIndicator(color: ColorApp.main),
              );
            }

            if (index >= data.length) return const SizedBox.shrink();

            final item = data[index];
            if (item == null) return const SizedBox.shrink();

            final itemId = item['id']?.toString() ?? 'item_$index';
            final stableKey = 'tab_${_currentTabIndex}_item_${itemId}_$index';

            return CategoryFollowDropItem(
              key: ValueKey(stableKey),
              item: item,
            );
          },
        ),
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
      mainAxisSize: MainAxisSize.min,
      children: [
        // Tab bar
        Container(
          color: Colors.white,
          height: 36,
          child: _portfolioController.tabItems.isNotEmpty
              ? DefaultTabController(
                  length: _portfolioController.tabItems.length,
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
                    tabs: _buildTabs(),
                  ),
                )
              : const SizedBox.shrink(),
        ),

        const SizedBox(height: 2),

        // Sort header
        Container(
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                () => GestureDetector(
                    onTap: () {
                      _portfolioController.checkRating.value = false;
                      _portfolioController.checkProfit.value = false;

                      if(_portfolioController.checkFollow.value) {
                        if(_portfolioController.sort.value == 'follower-desc') {
                          _portfolioController.sort.value = 'follower-asc';
                        } else if(_portfolioController.sort.value == 'follower-asc') {
                          _portfolioController.sort.value = 'follower-desc';
                        }
                      } else {
                        _portfolioController.sort.value = 'follower-desc';
                      }

                      _portfolioController.checkFollow.value = true;
                      _portfolioController.changeSort();
                    },
                    child: Row(
                      children: [
                        Text(
                          'No. followers',
                          style: TextStyle(
                              fontSize: 12,
                              height: 1.16,
                              fontWeight: FontWeight.w500,
                              color: _portfolioController.checkFollow.value ? ColorApp.main : ColorApp.textGrey2),
                        ),
                        SizedBox(width: 4),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/fillter-top.svg',
                              color: _portfolioController.sort.value == 'follower-asc' ? ColorApp.main : ColorApp.textGrey2,
                            ),
                            SizedBox(height: 2),
                            SvgPicture.asset(
                              'assets/icons/fillter-bottom.svg',
                              color: _portfolioController.sort.value == 'follower-desc' ? ColorApp.main : ColorApp.textGrey2,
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
                      _portfolioController.checkFollow.value = false;
                      _portfolioController.checkProfit.value = false;

                      if(_portfolioController.checkRating.value) {
                        if(_portfolioController.sort.value == 'rating-desc') {
                          _portfolioController.sort.value = 'rating-asc';
                        } else if(_portfolioController.sort.value == 'rating-asc') {
                          _portfolioController.sort.value = 'rating-desc';
                        }
                      } else {
                        _portfolioController.sort.value = 'rating-desc';
                      }

                      _portfolioController.checkRating.value = true;
                      _portfolioController.changeSort();
                    },
                    child: Row(
                      children: [
                        Text(
                          'Rating',
                          style: TextStyle(
                              fontSize: 12,
                              height: 1.16,
                              fontWeight: FontWeight.w500,
                              color: _portfolioController.checkRating.value ? ColorApp.main : ColorApp.textGrey2),
                        ),
                        SizedBox(width: 4),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/fillter-top.svg',
                              color: _portfolioController.sort.value == 'rating-asc' ? ColorApp.main : ColorApp.textGrey2,
                            ),
                            SizedBox(height: 2),
                            SvgPicture.asset(
                              'assets/icons/fillter-bottom.svg',
                              color: _portfolioController.sort.value == 'rating-desc' ? ColorApp.main : ColorApp.textGrey2,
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
                      _portfolioController.checkFollow.value = false;
                      _portfolioController.checkRating.value = false;

                      if(_portfolioController.checkProfit.value) {
                        if(_portfolioController.sort.value == 'profit-desc') {
                          _portfolioController.sort.value = 'profit-asc';
                        } else if(_portfolioController.sort.value == 'profit-asc') {
                          _portfolioController.sort.value = 'profit-desc';
                        }
                      } else {
                        _portfolioController.sort.value = 'profit-desc';
                      }

                      _portfolioController.checkProfit.value = true;
                      _portfolioController.changeSort();
                    },
                    child: Row(
                      children: [
                        Text(
                          '% lợi nhuận',
                          style: TextStyle(
                              fontSize: 12,
                              height: 1.16,
                              fontWeight: FontWeight.w500,
                              color: _portfolioController.checkProfit.value ? ColorApp.main : ColorApp.textGrey2),
                        ),
                        SizedBox(width: 4),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/icons/fillter-top.svg',
                              color: _portfolioController.sort.value == 'profit-asc' ? ColorApp.main : ColorApp.textGrey2,
                            ),
                            SizedBox(height: 2),
                            SvgPicture.asset(
                              'assets/icons/fillter-bottom.svg',
                              color: _portfolioController.sort.value == 'profit-desc' ? ColorApp.main : ColorApp.textGrey2,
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

        // Tab content với calculated height
        SizedBox(
          height: contentHeight,
          child: _buildTabViews(),
        ),
      ],
    );
  }
}
