import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/ranking_controllers/ranking_controller.dart';
import 'package:gfin/models/portfolio/portfolio.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:get/get.dart';

import '../../controllers/ranking_controllers/search_controller.dart';
import '../../services/response/api_status.dart';
import '../widgets/button_primary.dart';
import 'category_item.dart';

class CategoryRanking extends StatefulWidget {
  @override
  _CategoryRankingState createState() => _CategoryRankingState();
}

class _CategoryRankingState extends State<CategoryRanking>
    with SingleTickerProviderStateMixin {
  final SearchPortfolioController searchController =
      Get.put(SearchPortfolioController());
  final RankingController rankingController = Get.put(RankingController());

  int _currentIndex = 0;
  ScrollController? _scrollController;

  @override
  void initState() {
    super.initState();
    rankingController.initData();
    _initScrollController();
  }

  void _initScrollController() {
    _scrollController = ScrollController();
    _scrollController!.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController?.removeListener(_scrollListener);
    _scrollController?.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController != null &&
        _scrollController!.hasClients &&
        _scrollController!.position.pixels >=
            _scrollController!.position.maxScrollExtent - 200) {
      if (rankingController.hasMoreData && !rankingController.isLoadingMore) {
        rankingController.loadMoreCurrentTab();
      }
    }
  }

  List<Tab> buildTabs(int currentIndex) {
    return List.generate(rankingController.tabItems.length, (index) {
      final item = rankingController.tabItems[index];
      final bool hasIcon = item['icon'] != null;
      final bool hasTitle = item['title'] != null;

      return Tab(
        child: Container(
          padding:
              EdgeInsets.symmetric(vertical: 8, horizontal: hasIcon ? 16 : 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (hasIcon) ...[
                SvgPicture.asset(
                  item['icon'],
                  width: 16,
                  color: _currentIndex == index
                      ? ColorApp.main
                      : ColorApp.textGrey2,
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
                    color: _currentIndex == index
                        ? ColorApp.main
                        : ColorApp.textGrey2,
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildDataContent(List<dynamic> data, bool isLoadingMore) {
    return Expanded(
      child: RefreshIndicator(
        onRefresh: () => rankingController.refreshCurrentTab(),
        color: ColorApp.main,
        child: ListView.builder(
          controller: _scrollController,
          itemCount: data.length + (isLoadingMore ? 1 : 0),
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          itemBuilder: (context, index) {
            if (index == data.length) {
              return Container(
                padding: EdgeInsets.all(16),
                alignment: Alignment.center,
                child: const CircularProgressIndicator(
                  color: ColorApp.main,
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: CategoryItem(
                data: Portfolio.fromMap(data[index]),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildTabContent() {
    return Obx(() {
      final apiResponse = rankingController.currentTabApiResponse;
      final data = rankingController.currentTabData;
      final isLoadingMore = rankingController.isLoadingMore;

      if (apiResponse.status == Status.loading && data.isEmpty) {
        return const SizedBox(
          height: 200,
          child: Center(
            child: CircularProgressIndicator(
              color: ColorApp.main,
            ),
          ),
        );
      }

      if (apiResponse.status == Status.error && data.isEmpty) {
        return Container(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Có lỗi xảy ra',
                  style: TextStyle(
                    fontSize: 16,
                    color: ColorApp.textGrey2,
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => rankingController.refreshCurrentTab(),
                  child: Text('Thử lại'),
                ),
              ],
            ),
          ),
        );
      }

      if (data.isEmpty) {
        return Container(
          height: 200,
          child: const Center(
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

      return Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDataContent(data, isLoadingMore),
          ],
        ),
      );
    });
  }

  Widget _buildFilterHeader() {
    return Container(
      height: 30,
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildFilterItem('No. followers'),
          _buildFilterItem('Rating'),
          _buildFilterItem('% lợi nhuận'),
        ],
      ),
    );
  }

  Widget _buildFilterItem(String title) {
    return GestureDetector(
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              height: 1.16,
              fontWeight: FontWeight.w500,
              color: ColorApp.textGrey2,
            ),
          ),
          SizedBox(width: 4),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/icons/fillter-top.svg',
                color: ColorApp.textGrey2,
              ),
              SizedBox(height: 2),
              SvgPicture.asset(
                'assets/icons/fillter-bottom.svg',
                color: ColorApp.textGrey2,
              )
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(12)),
        height: MediaQuery.of(context).size.height * 0.74,
        child: searchController.searchList.value.status == Status.loading
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),
              )
            : Column(
                children: [
                  if (searchController.checkSearch.value)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      decoration: const BoxDecoration(
                        color: ColorApp.main,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Obx(() => Text(
                            '${searchController.searchList.value.data?['total']} Danh mục',
                            style: const TextStyle(
                                fontSize: 18,
                                height: 1.3,
                                fontWeight: FontWeight.w600,
                                color: Colors.white),
                          )),
                    )
                  else
                    DefaultTabController(
                      length: rankingController.tabItems.length,
                      child: TabBar(
                        tabAlignment: TabAlignment.start,
                        onTap: (index) {
                          setState(() {
                            _currentIndex = index;
                            rankingController.currentIndex.value = index;
                            rankingController.setCurrentIndex(index);
                          });
                        },
                        padding: EdgeInsets.zero,
                        labelPadding: EdgeInsets.zero,
                        labelColor: ColorApp.main,
                        indicator: const UnderlineTabIndicator(
                          borderSide:
                              BorderSide(color: ColorApp.main, width: 2),
                        ),
                        isScrollable: true,
                        indicatorWeight: 2.0,
                        tabs: buildTabs(_currentIndex),
                      ),
                    ),
                  SizedBox(height: 2),
                  Visibility(
                    visible: !searchController.checkSearch.value,
                    child: Container(
                        height: 30,
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(
                                    () => GestureDetector(
                                  onTap: () {
                                    rankingController.checkRating.value = false;
                                    rankingController.checkProfit.value = false;

                                    if(rankingController.checkFollow.value) {
                                      if(rankingController.sort.value == 'follower-desc') {
                                        rankingController.sort.value = 'follower-asc';
                                      } else if(rankingController.sort.value == 'follower-asc') {
                                        rankingController.sort.value = 'follower-desc';
                                      }
                                    } else {
                                      rankingController.sort.value = 'follower-desc';
                                    }

                                    rankingController.checkFollow.value = true;
                                    rankingController.changeSort();
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        'No. followers',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1.16,
                                            fontWeight: FontWeight.w500,
                                            color: rankingController.checkFollow.value ? ColorApp.main : ColorApp.textGrey2),
                                      ),
                                      SizedBox(width: 4),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            'assets/icons/fillter-top.svg',
                                            color: rankingController.sort.value == 'follower-asc' ? ColorApp.main : ColorApp.textGrey2,
                                          ),
                                          SizedBox(height: 2),
                                          SvgPicture.asset(
                                            'assets/icons/fillter-bottom.svg',
                                            color: rankingController.sort.value == 'follower-desc' ? ColorApp.main : ColorApp.textGrey2,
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
                                    rankingController.checkFollow.value = false;
                                    rankingController.checkProfit.value = false;

                                    if(rankingController.checkRating.value) {
                                      if(rankingController.sort.value == 'rating-desc') {
                                        rankingController.sort.value = 'rating-asc';
                                      } else if(rankingController.sort.value == 'rating-asc') {
                                        rankingController.sort.value = 'rating-desc';
                                      }
                                    } else {
                                      rankingController.sort.value = 'rating-desc';
                                    }

                                    rankingController.checkRating.value = true;
                                    rankingController.changeSort();
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        'Rating',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1.16,
                                            fontWeight: FontWeight.w500,
                                            color: rankingController.checkRating.value ? ColorApp.main : ColorApp.textGrey2),
                                      ),
                                      SizedBox(width: 4),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            'assets/icons/fillter-top.svg',
                                            color: rankingController.sort.value == 'rating-asc' ? ColorApp.main : ColorApp.textGrey2,
                                          ),
                                          SizedBox(height: 2),
                                          SvgPicture.asset(
                                            'assets/icons/fillter-bottom.svg',
                                            color: rankingController.sort.value == 'rating-desc' ? ColorApp.main : ColorApp.textGrey2,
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
                                    rankingController.checkFollow.value = false;
                                    rankingController.checkRating.value = false;

                                    if(rankingController.checkProfit.value) {
                                      if(rankingController.sort.value == 'profit-desc') {
                                        rankingController.sort.value = 'profit-asc';
                                      } else if(rankingController.sort.value == 'profit-asc') {
                                        rankingController.sort.value = 'profit-desc';
                                      }
                                    } else {
                                      rankingController.sort.value = 'profit-desc';
                                    }

                                    rankingController.checkProfit.value = true;
                                    rankingController.changeSort();
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        '% lợi nhuận',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1.16,
                                            fontWeight: FontWeight.w500,
                                            color: rankingController.checkProfit.value ? ColorApp.main : ColorApp.textGrey2),
                                      ),
                                      SizedBox(width: 4),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            'assets/icons/fillter-top.svg',
                                            color: rankingController.sort.value == 'profit-asc' ? ColorApp.main : ColorApp.textGrey2,
                                          ),
                                          SizedBox(height: 2),
                                          SvgPicture.asset(
                                            'assets/icons/fillter-bottom.svg',
                                            color: rankingController.sort.value == 'profit-desc' ? ColorApp.main : ColorApp.textGrey2,
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                )
                            )
                          ],
                        ),
                      )
                  ),
                  SizedBox(height: 10),
                  if (searchController.checkSearch.value)
                    Flexible(
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                          height: MediaQuery.of(context).size.height * 0.62,
                          child: Obx(() => ListView.builder(
                            itemCount: searchController
                                .searchList.value.data?['data'].length ??
                                0,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.only(bottom: 16),
                            itemBuilder: (context, index) {
                              Portfolio portfolio = Portfolio.fromMap(
                                  searchController
                                      .searchList.value.data?['data'][index]);
                              return Padding(
                                padding: EdgeInsets.only(bottom: 16),
                                child: CategoryItem(
                                  data: portfolio,
                                ),
                              );
                            },
                          )),
                        )
                    )
                  else
                    Expanded(child: buildTabContent()),
                ],
              ),
      ),
    );
  }
}
