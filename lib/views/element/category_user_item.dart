import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/element/popup_error.dart';
import 'package:gfin/views/element/popup_notify.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../controllers/app_controllers/user_controller.dart';
import '../../controllers/home_controllers/category_controllers/category_controller.dart';

class CategoryUserItem extends StatefulWidget {
  const CategoryUserItem({
    this.item,
  });

  final dynamic item;

  @override
  _CategoryUserItemState createState() => _CategoryUserItemState();
}

class _CategoryUserItemState extends State<CategoryUserItem> with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;
  int status = 2;
  CategoryController categoryController = Get.put(CategoryController());
  UserController userController = Get.find<UserController>();


  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotify(),
    );
  }

  void _showPopupConfirmUnFollow() {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        title: 'Bỏ theo dõi danh mục',
        content: 'Bạn có muốn bỏ theo dõi danh mục này không. Nếu bỏ theo dõi mọi chi phí để theo dõi sẽ không thể hoàn lại!',
        textButton: 'Xác nhận',
        event: () async {
          await categoryController.handleUnFollowPortfolio(widget.item['id']);
          userController.refreshData();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool checkAdmin = false;
    if(widget.item['owner_id'] == userController.userRes.value.data?.id) {
      checkAdmin = true;
    }

    Color colorButton = categoryController.getButtonProperty(id: widget.item['id'], total: widget.item['total_followers'], limit: widget.item['limit_followers'], type: 'color', isAdmin: checkAdmin);
    String iconButton = categoryController.getButtonProperty(id: widget.item['id'], total: widget.item['total_followers'], limit: widget.item['limit_followers'], type: 'icon', isAdmin: checkAdmin);
    String textButton = categoryController.getButtonProperty(id: widget.item['id'], total: widget.item['total_followers'], limit: widget.item['limit_followers'], type: 'text', isAdmin: checkAdmin);
    Color colorText = categoryController.getButtonProperty(id: widget.item['id'], total: widget.item['total_followers'], limit: widget.item['limit_followers'], type: 'colorText', isAdmin: checkAdmin);

    return
      GestureDetector(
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Row(
                        children: [
                          Container(
                            clipBehavior: Clip.hardEdge,
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8)
                            ),
                            child: widget.item['image'] != null &&
                                widget.item['image'].isNotEmpty
                                ? Image.network(
                              widget.item['image'],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Image.asset(
                                'assets/images/ava1.png',
                              ),
                            )
                                : Image.asset('assets/images/ava1.png'),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.item['title'] ?? '',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.28,
                                      height: 1,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(widget.item['total_followers'].toString(),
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
                                      Text('${widget.item['total_stock_symbols']} mã',
                                        style: const TextStyle(
                                            fontSize: 12,
                                            height: 1,
                                            letterSpacing: -0.24,
                                            color: ColorApp.textGrey2
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              )
                          ),
                        ],
                      )
                  ),
                  SizedBox(width: 8),
                  SizedBox(
                    height: 28,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          backgroundColor: colorButton,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        onPressed: () {
                          if(!checkAdmin) {
                            _showPopupConfirmUnFollow();
                          } else {
                            categoryController.handleGetItemPortFolio(widget.item['id']);
                            Get.toNamed(Routes.categoryInfo);
                          }
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              iconButton,
                            ),
                            SizedBox(width: 6),
                            Text(textButton,
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.28,
                                  height: 0.7,
                                  color: colorText
                              ),
                            )
                          ],
                        )
                    ),
                  )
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
                              Text('${widget.item['fee']}',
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
              )
            ],
          ),
        ),
      );
  }

}

