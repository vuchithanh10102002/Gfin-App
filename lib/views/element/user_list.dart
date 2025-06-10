import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/user_item.dart';
import 'package:get/get.dart';
import 'dart:math' as math;

import '../../controllers/home_controllers/home_controller.dart';
import '../../services/response/api_status.dart';
import '../widgets/button_primary.dart';

class UserList extends StatefulWidget {
  @override
  _UserListState createState() => _UserListState();
}

class _UserListState extends State<UserList> with SingleTickerProviderStateMixin {
  final HomeController homeController = Get.find<HomeController>();
  ScrollController? _scrollController;
  bool isExpanded = false;

  int get itemCount => isExpanded ? (homeController.currentTabData.length) :
  (homeController.currentTabData.length > 4 ? 4 : homeController.currentTabData.length);

  @override
  void initState() {
    super.initState();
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
        _scrollController!.position.pixels >= _scrollController!.position.maxScrollExtent - 200) {
      // Khi scroll gần đến cuối (còn 200px), load more
      if (homeController.hasMoreData && !homeController.isLoadingMore && isExpanded) {
        homeController.loadMoreCurrentTab();
      }
    }
  }

  List<Tab> buildTabs() {
    return List.generate(homeController.tabItems.length, (index) {
      final item = homeController.tabItems[index];

      return Tab(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Text(
            item['title'],
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.43,
            ),
          ),
        ),
      );
    });
  }

  Widget buildTabContent() {
    return Obx(() {
      final apiResponse = homeController.currentTabApiResponse;
      final data = homeController.currentTabData;
      final isLoadingMore = homeController.isLoadingMore;

      // Loading state cho lần đầu load
      if (apiResponse.status == Status.loading && data.isEmpty) {
        return Container(
          height: 200,
          child: Center(
            child: CircularProgressIndicator(
              color: ColorApp.main,
            ),
          ),
        );
      }

      // Error state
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
                  onPressed: () => homeController.refreshCurrentTab(),
                  child: Text('Thử lại'),
                ),
              ],
            ),
          ),
        );
      }

      // Empty state
      if (data.isEmpty) {
        return Container(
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

      // Success state with data
      return Column(
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 66,
                    child: const Text(
                      'Top',
                      style: TextStyle(
                          fontSize: 12,
                          height: 1
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Chuyên gia',
                    style: TextStyle(
                        fontSize: 12,
                        height: 1
                    ),
                  ),
                ],
              ),
              RichText(
                textAlign: TextAlign.right,
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Lãi/lỗ DM',
                      style: TextStyle(
                        color: ColorApp.textGrey2,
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
          SizedBox(height: 16),

          // List items
          isExpanded ?
          // Expanded view với scroll và load more
          Container(
            height: 400, // Chiều cao cố định cho scroll
            child: RefreshIndicator(
              onRefresh: () => homeController.refreshCurrentTab(),
              color: ColorApp.main,
              child: ListView.builder(
                controller: _scrollController,
                itemCount: data.length + (isLoadingMore ? 1 : 0),
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                itemBuilder: (context, index) {
                  // Hiển thị loading indicator ở cuối list khi đang load more
                  if (index == data.length) {
                    return Container(
                      padding: EdgeInsets.all(16),
                      alignment: Alignment.center,
                      child: CircularProgressIndicator(
                        color: ColorApp.main,
                      ),
                    );
                  }

                  // Hiển thị data item
                  return Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: UserItem(
                      data: data[index],
                      index: index,
                    ),
                  );
                },
              ),
            ),
          ) :
          // Collapsed view - chỉ hiển thị 4 items đầu
          ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: itemCount,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: UserItem(
                  data: data[index],
                  index: index,
                ),
              );
            },
          ),

          // Expand/Collapse button
          if (data.length > 4)
            SizedBox(
              height: 24,
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: TextButton(
                      style: TextButton.styleFrom(
                          padding: EdgeInsets.zero
                      ),
                      onPressed: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                        // Nếu mở rộng và chưa có nhiều data, load thêm
                        if (isExpanded && data.length <= 8 && homeController.hasMoreData) {
                          homeController.loadMoreCurrentTab();
                        }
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
                                letterSpacing: -0.28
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
                    ),
                  ),
                ],
              ),
            ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Xếp hạng chuyên gia'.toUpperCase(),
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.3
                ),
              )
            ],
          ),
          SizedBox(height: 16),

          // Tab bar
          Obx(() => DefaultTabController(
            length: homeController.tabItems.length,
            initialIndex: homeController.currentIndexValue,
            child: TabBar(
              tabAlignment: TabAlignment.start,
              onTap: (index) {
                homeController.setCurrentIndex(index);
                // Reset expand state khi chuyển tab
                setState(() {
                  isExpanded = false;
                });
                // Reset scroll position
                if (_scrollController?.hasClients == true) {
                  _scrollController!.animateTo(
                    0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                }
              },
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.zero,
              labelColor: ColorApp.main,
              unselectedLabelColor: ColorApp.textGrey2,
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(color: ColorApp.main, width: 2),
              ),
              isScrollable: true,
              indicatorWeight: 2.0,
              tabs: buildTabs(),
            ),
          )),

          SizedBox(height: 16),

          // Tab content với animation
          AnimatedSize(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: buildTabContent(),
          ),
        ],
      ),
    );
  }
}