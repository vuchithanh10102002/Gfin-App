import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_list_controller.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/category_drag_item.dart';
import 'package:gfin/views/element/popup_category.dart';
import 'dart:math' as math;

import '../../app/routes.dart';
import '../../controllers/app_controllers/user_controller.dart';
import '../../controllers/home_controllers/category_controllers/category_follow_controller.dart';
import '../../models/portfolio/portfolio.dart';
import '../widgets/button_primary.dart';
import 'category_follow_item.dart';
import 'category_item.dart';
import 'countdown.dart';
import 'package:get/get.dart';

class CategoryFollow extends StatefulWidget {
  @override
  _CategoryFollowState createState() => _CategoryFollowState();
}

class _CategoryFollowState extends State<CategoryFollow>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;

  // Kiểm tra xem tất cả dữ liệu đã được tải xong chưa
  bool get isFullyLoaded {
    final tabItem = categoryFollowController.pinnedItemsView;
    final isLoading = categoryFollowController.isLoading;

    // Kiểm tra trạng thái loading chung
    if (isLoading) return false;

    // Kiểm tra trạng thái loading của owner data và stocks data cho từng item
    for (var item in tabItem) {
      if (categoryFollowController.isOwnerDataLoading(item['owner_id'] ?? 0)) {
        return false;
      }
      if (categoryFollowController.isStocksDataLoading(item['id'] ?? 0)) {
        return false;
      }
    }

    return true;
  }

  final CategoryFollowController categoryFollowController =
      Get.put(CategoryFollowController());
  final CategoryController categoryController =
      Get.put(CategoryController(), permanent: true);
  final CategoryListController categoryListController =
      Get.put(CategoryListController());

  List<Widget> items = List.generate(
      8,
      (index) => CategoryFollowItem(
            item: null,
          ));
  final UserController userController = Get.find<UserController>();

  int _getFilteredItemCount() {
    if (categoryListController.portfolioListRes.value.data == null) return 0;

    return categoryListController.portfolioListRes.value.data!
        .where(
            (item) => item['owner_id'] != userController.userRes.value.data?.id)
        .take(3)
        .length;
  }

  Portfolio _getFilteredPortfolio(int index) {
    List<dynamic> filteredData = categoryListController
        .portfolioListRes.value.data!
        .where(
            (item) => item['owner_id'] != userController.userRes.value.data?.id)
        .take(3)
        .toList();

    return Portfolio.fromMap(filteredData[index]);
  }

  List<Tab> buildTabs(List<dynamic> tabItem, int currentIndex) {
    return List.generate(tabItem.length, (index) {
      return Tab(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/icons/pin.svg',
                color: categoryFollowController.currentIndex.value == index
                    ? ColorApp.main
                    : ColorApp.textGrey2,
                width: 14,
                height: 14,
              ),
              const SizedBox(width: 4),
              Text(
                tabItem[index]['title'] ?? 'Loading...',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.43,
                  color: categoryFollowController.currentIndex.value == index
                      ? ColorApp.main
                      : ColorApp.textGrey2,
                ),
              )
            ],
          ),
        ),
      );
    });
  }

  Widget _buildTabContent(List<dynamic> tabItem, int index) {
    final item = tabItem[index];
    final ownerData = item['owner_data'];

    final isOwnerDataLoading =
        categoryFollowController.isOwnerDataLoading(item['owner_id'] ?? 0);

    return Container(
      padding: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.black.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: item['image'] != null && item['image'].isNotEmpty
                    ? Image.network(
                        item['image'],
                        width: 40,
                        height: 40,
                        errorBuilder: (context, error, stackTrace) =>
                            Image.asset(
                          'assets/images/ava1.png',
                          width: 40,
                          height: 40,
                        ),
                      )
                    : Image.asset(
                        'assets/images/ava1.png',
                        width: 40,
                        height: 40,
                      ),
              ),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hiển thị loading hoặc tên owner
                  isOwnerDataLoading
                      ? Container(
                          width: 100,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        )
                      : Text(
                          ownerData != null && ownerData['fullname'] != null
                              ? ownerData['fullname']
                              : 'Unknown User',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.24,
                            height: 1,
                          ),
                        ),
                  SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 20,
                        padding:
                            EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        decoration: BoxDecoration(
                          color: item['status'] == 0
                              ? ColorApp.colorYellow
                              : ColorApp.colorRed,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          item['status'] == 0 ? 'CHƯA CHỐT' : 'ĐÃ CHỐT',
                          style: const TextStyle(
                            fontSize: 10,
                            letterSpacing: 0.4,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            height: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: ColorApp.backgroundGrey3,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: item['avg_profit_loss_txt'] ?? '+0%',
                                style: const TextStyle(
                                  color: ColorApp.textGreen,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  height: 1,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const TextSpan(
                                text: '/7d',
                                style: TextStyle(
                                  color: ColorApp.textGrey2,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  height: 1,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              backgroundColor: ColorApp.backgroundPurple,
              padding: const EdgeInsets.all(12),
              minimumSize: const Size(71, 34),
            ),
            onPressed: () {
              categoryController.handleGetItemPortFolio(item['id']);
              // Get.toNamed(Routes.categoryInfo);
            },
            child: const Text(
              'Chi tiết',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.24,
                height: 1,
                color: ColorApp.textGrey2,
              ),
            ),
          )
        ],
      ),
    );
  }

  // Widget hiển thị skeleton loading cho stock item
  Widget _buildStockLoadingSkeleton() {
    return Container(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          // Stock code skeleton
          Container(
            width: 60,
            child: Container(
              width: 40,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          SizedBox(width: 12),
          // Price skeleton
          Container(
            width: 80,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          Spacer(),
          // Percentage skeleton
          Container(
            width: 60,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> buildTabViews(List<dynamic> tabItem) {
    return List.generate(tabItem.length, (index) {
      final stocks = tabItem[index]['stocks'] ?? [];
      final portfolioId = tabItem[index]['id'];
      final isStocksLoading =
          categoryFollowController.isStocksDataLoading(portfolioId ?? 0);

      return Visibility(
        visible: categoryFollowController.currentIndex.value == index,
        child: Column(
          children: [
            _buildTabContent(tabItem, index),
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
                        style: TextStyle(fontSize: 12, height: 1),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Giá hiện tại',
                      style: TextStyle(fontSize: 12, height: 1),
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
            // Stock List với Loading State
            if (isStocksLoading)
              // Hiển thị skeleton loading khi đang tải stocks
              Column(
                children:
                    List.generate(4, (index) => _buildStockLoadingSkeleton()),
              )
            else if (stocks.isEmpty)
              // Hiển thị empty state khi không có stocks
              Container(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Column(
                  children: [
                    Icon(
                      Icons.inbox_outlined,
                      size: 48,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Không có cổ phiếu nào',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              )
            else
              // Hiển thị danh sách stocks
              ListView.builder(
                padding: EdgeInsets.zero,
                itemCount:
                    isExpanded ? stocks.length : math.min(4, stocks.length),
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, stockIndex) {
                  return Container(
                      padding: EdgeInsets.only(bottom: 16),
                      child: CategoryFollowItem(item: stocks[stockIndex], portfolioId: portfolioId,));
                },
              ),
            // SizedBox(height: 4),
            // Chỉ hiển thị buttons khi không loading và có stocks
            if (!isStocksLoading && stocks.isNotEmpty)
              TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isExpanded ? 'Rút gọn' : 'Xem thêm',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1,
                        letterSpacing: -0.28,
                      ),
                    ),
                    SizedBox(width: 4),
                    Transform.rotate(
                      angle: isExpanded ? math.pi : 0,
                      child: SvgPicture.asset(
                        'assets/icons/arrow-down-2.svg',
                      ),
                    ),
                  ],
                ),
              )
              // Row(
              //   children: [
              //     Expanded(
              //       flex: 1,
              //       child:
              //       ,
              //     ),
              //     // SizedBox(width: 16),
              //     // Expanded(
              //     //   flex: 1,
              //     //   child: ButtonPrimary(
              //     //     event: () {
              //     //       print(portfolioId);
              //     //       categoryFollowController.handleSendQuickOrder(portfolioId);
              //     //     },
              //     //     title: 'Đặt lệnh nhanh',
              //     //     height: 40,
              //     //   ),
              //     // )
              //   ],
              // )
          ],
        ),
      );
    });
  }

  void _showReorderPopup() async {
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => PopupCategory(
          onSave: (savedData) {
            // Callback khi save thành công (optional)
            setState(() {
              // UI sẽ tự động update nhờ Obx()
            });
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Danh mục theo dõi'.toUpperCase(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
              Obx(() {
                final portfolioFollowData =
                    categoryFollowController.portfolioFollowRes.value.data;
                final hasFollowedFromAPI =
                    portfolioFollowData?.isNotEmpty ?? false;
                final hasAnyFollowedPortfolios = hasFollowedFromAPI;

                if (hasAnyFollowedPortfolios) {
                  return SizedBox(
                    height: 24,
                    width: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: _showReorderPopup,
                      icon: SvgPicture.asset(
                        'assets/icons/pin.svg',
                        color: ColorApp.textGrey3,
                      ),
                    ),
                  );
                }

                return SizedBox();
              })
            ],
          ),
          SizedBox(height: 16),

          // Sử dụng Obx để reactive với pinnedItemsView
          Obx(() {
            final tabItem = categoryFollowController.pinnedItemsView;
            final isLoading = categoryFollowController.isLoading;

            final portfolioFollowData =
                categoryFollowController.portfolioFollowRes.value.data;

            // Tính toán có portfolio nào được follow không
            final hasFollowedFromAPI = portfolioFollowData?.isNotEmpty ?? false;
            final hasAnyFollowedPortfolios = hasFollowedFromAPI;

            // Hiển thị loading khi đang load data ban đầu
            // if (isLoading && tabItem.isEmpty) {
            //   return const Center(
            //     child: CircularProgressIndicator(
            //       valueColor: AlwaysStoppedAnimation<Color>(ColorApp.main),
            //     ),
            //   );
            // }

            // Hiển thị empty nếu không có danh mục nào follow
            if (!isLoading && !hasAnyFollowedPortfolios && isFullyLoaded) {
              return Column(
                children: [
                  Image.asset('assets/images/followers.png'),
                  const SizedBox(height: 12),
                  const Text(
                    'Bạn chưa theo dõi danh mục nào',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Xem thử các gợi ý dưới đây hoặc xem thêm tại danh sách danh mục nhiều lãi nhất.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: -0.28,
                      color: ColorApp.textGrey3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: _getFilteredItemCount(),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      Portfolio portfolio = _getFilteredPortfolio(index);
                      return Container(
                        padding: EdgeInsets.only(bottom: 12),
                        child: CategoryItem(
                          data: portfolio,
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        Get.toNamed(Routes.search);
                      },
                      style: FilledButton.styleFrom(
                        side: const BorderSide(
                          color: ColorApp.main,
                          width: 2,
                        ),
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Tìm danh mục',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: ColorApp.main,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              );
            }

            // Hiển thị empty state nếu không có data
            if (hasAnyFollowedPortfolios && tabItem.isEmpty && isFullyLoaded) {
              return Column(
                children: [
                  Image.asset('assets/images/followers.png'),
                  const SizedBox(height: 12),
                  const Text(
                    'Bạn chưa ghim danh mục nào',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _showReorderPopup,
                      style: FilledButton.styleFrom(
                        side: const BorderSide(
                          color: ColorApp.main,
                          width: 2,
                        ),
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Ghim danh mục',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: ColorApp.main,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              );
            } // Hiển thị data khi có và đã tải xong
            return Column(
              children: [
                if (!isFullyLoaded)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else
                  DefaultTabController(
                    initialIndex: categoryFollowController.currentIndex.value,
                    length: tabItem.length,
                    child: TabBar(
                      tabAlignment: TabAlignment.start,
                      onTap: (index) {
                        setState(() {
                          categoryFollowController.currentIndex.value = index;
                        });
                      },
                      padding: EdgeInsets.zero,
                      labelPadding: EdgeInsets.zero,
                      labelColor: ColorApp.main,
                      indicator: const UnderlineTabIndicator(
                        borderSide: BorderSide(color: ColorApp.main, width: 2),
                      ),
                      isScrollable: true,
                      indicatorWeight: 2.0,
                      tabs: buildTabs(
                          tabItem, categoryFollowController.currentIndex.value),
                    ),
                  ),
                if (isFullyLoaded) ...[
                  SizedBox(height: 16),
                  AnimatedSize(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: Column(
                      children: buildTabViews(tabItem),
                    ),
                  ),
                ]
              ],
            );
          }),
        ],
      ),
    );
  }
}
