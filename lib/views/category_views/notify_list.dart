import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import '../../controllers/notify_controllers/notify_controller.dart';
import '../../services/response/api_status.dart';
import '../../utils/colorApp.dart';
import '../element/notify_item.dart';

class NotifyList extends StatefulWidget {
  const NotifyList({super.key});

  @override
  _NotifyListState createState() => _NotifyListState();
}

class _NotifyListState extends State<NotifyList> {
  final NotifyController notifyController = Get.put(NotifyController());
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Kiểm tra khi scroll đến gần cuối danh sách
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      notifyController.loadMoreData();
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return ScreenContainer(
        padding: 15,
        title: 'Thông báo',
        widget: Container(
          color: Colors.white,
          height: height,
          child: Column(
            children: [
              Obx(() {
                // Hiển thị loading khi lần đầu load
                if (notifyController.isFirstLoad.value &&
                    notifyController.notifyListRes.value.status == Status.loading) {
                  return const SizedBox(
                    height: 200,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: ColorApp.main,
                      ),
                    ),
                  );
                }

                List<dynamic> notifications = notifyController.notifyListRes.value.data ?? [];

                return Expanded(
                  child: RefreshIndicator(
                    onRefresh: notifyController.refreshData,
                    color: ColorApp.main,
                    child: ListView.builder(
                      controller: scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: notifications.length + 1, // +1 cho loading indicator
                      itemBuilder: (context, index) {
                        // Hiển thị các item thông báo
                        if (index < notifications.length) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: NotifyItem(item: notifications[index]),
                          );
                        }

                        // Hiển thị loading indicator cuối danh sách
                        return Obx(() {
                          if (notifyController.isLoadingMore.value) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: ColorApp.main,
                                ),
                              ),
                            );
                          }

                          if (!notifyController.hasMoreData.value && notifications.isNotEmpty) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: Text(
                                  'Đã hiển thị hết tất cả thông báo',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            );
                          }

                          return const SizedBox.shrink();
                        });
                      },
                    ),
                  ),
                );
              }),
              SizedBox(height: 100)
            ],
          ),
        ));
  }
}