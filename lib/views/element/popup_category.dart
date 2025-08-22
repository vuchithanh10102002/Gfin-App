import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_follow_controller.dart';
import 'package:gfin/views/element/category_drag_item.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:get/get.dart';

class PopupCategory extends StatefulWidget {
  final Function(List<dynamic>)? onSave;

  const PopupCategory({super.key, this.onSave});

  @override
  State<PopupCategory> createState() => _PopupCategoryState();
}

class _PopupCategoryState extends State<PopupCategory> {
  bool _dataInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    if (!_dataInitialized) {
      final CategoryFollowController controller = Get.find<CategoryFollowController>();
      await controller.preparePopupData();
      setState(() {
        _dataInitialized = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final CategoryFollowController controller = Get.find<CategoryFollowController>();
    double width = MediaQuery.of(context).size.width;

    return Dialog(
      insetPadding: EdgeInsets.all(15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width - 15,
          maxHeight: 520,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ghim danh mục theo dõi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(
                    height: 24,
                    width: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        // Cancel changes khi đóng popup
                        controller.cancelChanges();
                        Navigator.of(context).pop();
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/icon-x.svg',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Content
              Expanded(
                child: !_dataInitialized
                    ? const Center(child: CircularProgressIndicator())
                    : Obx(() {
                  // Loading state
                  if (controller.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  // Error state
                  if (controller.error.isNotEmpty &&
                      controller.pinnedItems.isEmpty &&
                      controller.unpinnedItems.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error, color: Colors.red, size: 48),
                          const SizedBox(height: 16),
                          Text(
                            controller.error,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              controller.loadInitialData();
                              controller.resetTempData();
                            },
                            child: const Text('Thử lại'),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView(
                    controller: controller.scrollController,
                    children: [
                      // Phần ghim
                      if (controller.pinnedItems.isNotEmpty) ...[
                        const Text(
                          'Đã ghim',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: const BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                      width: 1,
                                      color: Color.fromRGBO(0, 0, 0, 0.1)
                                  )
                              )
                          ),
                          child: ReorderableListView(
                            buildDefaultDragHandles: true,
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            onReorder: controller.reorderPinnedItems,
                            children: [
                              for (int index = 0; index < controller.pinnedItems.length; index++)
                                Container(
                                  key: ValueKey(controller.pinnedItems[index]['id']),
                                  child: CategoryDragItem(
                                    item: controller.pinnedItems[index],
                                    drag: true,
                                    controller: controller,
                                  ),
                                )
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Phần chưa ghim
                      if (controller.unpinnedItems.isNotEmpty) ...[
                        const Text(
                          'Chưa ghim',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ListView.builder(
                          itemCount: controller.unpinnedItems.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return CategoryDragItem(
                              item: controller.unpinnedItems[index],
                              drag: false,
                              controller: controller,
                            );
                          },
                        ),
                      ],

                      // Loading more indicator
                      if (controller.isLoadingMore)
                        const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                        ),

                      // End message
                      if (!controller.hasMoreData && controller.unpinnedItems.isNotEmpty)
                        const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(
                            child: Text(
                              'Đã hiển thị tất cả',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 16),

              // Action buttons
              ButtonPrimary(
                title: 'Xong',
                event: () async {
                  // Apply changes khi bấm "Xong"
                  await controller.applyChanges();

                  // Callback nếu có
                  if (widget.onSave != null) {
                    widget.onSave!(controller.pinnedItemsView);
                  }

                  Navigator.of(context).pop();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}