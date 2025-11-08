import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/app/routes.dart';
import 'package:gfin/controllers/ai_controllers/category_delete_controller.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:get/get.dart';
import 'package:gfin/views/element/popup_error.dart';

import '../../controllers/home_controllers/category_controllers/category_controller.dart';
import '../widgets/show_dialog_error.dart';

class CategoryCreatedItem extends StatefulWidget {
  CategoryCreatedItem({
    super.key, required this.item
  });

  dynamic item;

  @override
  _CategoryCreatedItemState createState() => _CategoryCreatedItemState();
}

class _CategoryCreatedItemState extends State<CategoryCreatedItem> {
  final CategoryDeleteController categoryDeleteController = Get.put(CategoryDeleteController());
  final CategoryController categoryController = Get.find<CategoryController>();

  void _showError(int id) {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        image: 'assets/images/erase.png',
        title: 'Chú ý?',
        content: 'Bạn có chắc chắn muốn xóa danh mục này không?',
        event: () async => await categoryDeleteController.handlePortfolioDelete(id),
      ),
    );
  }

  void _showError2(int id) {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        image: 'assets/images/trash-bin.png',
        title: 'Xóa danh mục?',
        content: 'Bạn đang thực hiện thao tác xóa danh mục. Danh mục ‘Market trends’ hiện có 489,234 người theo dõi. Để bảo vệ quyền lợi của các thành viên, chúng tôi sẽ gửi thông báo đến những người theo dõi, và danh mục sẽ chính thức bị xóa sau 30 ngày."',
        colorButton: ColorApp.main,
        textButton: 'Đồng ý xóa',
        event: () async => await categoryDeleteController.handlePortfolioDelete(id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return
      Slidable(
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: 0.144,
          children: [
            CustomSlidableAction(
              padding: EdgeInsets.zero,
              backgroundColor: Colors.transparent,
              onPressed: (_) {},
              child: GestureDetector(
                onTap: () {
                  if(widget.item['removed_in'] != '') {
                    showDialogError(error: 'Danh mục đang trong thời gian xóa!');
                  } else {
                    if(widget.item['total_followers'] <= 0) {
                      _showError(widget.item['id']);
                    } else {
                      _showError2(widget.item['id']);
                    }
                  }

                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ColorApp.colorRed,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SvgPicture.asset(
                    'assets/icons/trash.svg',
                  ),
                ),
              ),
            )
          ],
        ),
        child: GestureDetector(
          onTap: () {
            categoryController.handleGetItemPortFolio(widget.item['id']);
            Get.toNamed(Routes.categoryInfo);
          },
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      clipBehavior: Clip.hardEdge,
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8)
                      ),
                      child: widget.item['image'] != null && widget.item['image'].isNotEmpty
                          ? Image.network(
                        widget.item['image'],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          'assets/images/ava1.png',
                          fit: BoxFit.cover,
                        ),
                      )
                          : Image.asset(
                        'assets/images/ava1.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.item['title'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.32,
                            height: 1.44,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text('${widget.item['total_followers'] ?? 0}',
                                  style: const TextStyle(
                                      fontSize: 12,
                                      height: 1,
                                      letterSpacing: -0.24,
                                      color: ColorApp.textGrey2
                                  ),
                                ),
                                SizedBox(width: 4),
                                SvgPicture.asset(
                                  'assets/icons/following.svg',
                                )
                              ],
                            ),
                            SizedBox(width: 16),
                            Text('${widget.item['total_stock_symbols'] ?? 0} mã',
                              style: const TextStyle(
                                  fontSize: 12,
                                  height: 1,
                                  letterSpacing: -0.24,
                                  color: ColorApp.textGrey2
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.only(right: 12),
                        decoration: const BoxDecoration(
                            border: Border(
                                right: BorderSide(width: 1, color: ColorApp.borderColor5)
                            )
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Tỷ lệ lãi/lỗ BQ ',
                              style: TextStyle(
                                  fontSize: 12,
                                  height: 1,
                                  color: ColorApp.textGrey2,
                                  letterSpacing: -0.24
                              ),
                            ),
                            SizedBox(height: 4),
                            Text('${widget.item['avg_profit_loss_txt'] != '' ? widget.item['avg_profit_loss_txt'] : '0.0'}%',
                              style: TextStyle(
                                  fontSize: 14,
                                  height: 1.43,
                                  fontWeight: FontWeight.w600,
                                  color: widget.item['avg_profit_loss'] == 0.0 ? ColorApp.colorYellow : (widget.item['avg_profit_loss'] > 0 ? ColorApp.colorGreen : ColorApp.colorRed),
                                  letterSpacing: -0.24
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        decoration: const BoxDecoration(
                            border: Border(
                                right: BorderSide(width: 1, color: ColorApp.borderColor5)
                            )
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Phí hàng tháng',
                              style: TextStyle(
                                  fontSize: 12,
                                  height: 1,
                                  color: ColorApp.textGrey2,
                                  letterSpacing: -0.24
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(widget.item['fee'].toString(),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    height: 1.43,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                SvgPicture.asset(
                                  'assets/icons/coin.svg',
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(left: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Trạng thái',
                              style: TextStyle(
                                  fontSize: 12,
                                  height: 1,
                                  color: ColorApp.textGrey2,
                                  letterSpacing: -0.24
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  height: 20,
                                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                  decoration: BoxDecoration(
                                      color: widget.item['status'] == 0 ? ColorApp.colorYellow : ColorApp.colorRed,
                                      borderRadius: BorderRadius.circular(16)
                                  ),
                                  child: Text(widget.item['status'] == 0 ? 'CHƯA CHỐT' : 'ĐÃ CHỐT',
                                    style: const TextStyle(
                                        fontSize: 10,
                                        letterSpacing: 0.4,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        height: 1.2
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  }
}

