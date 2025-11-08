import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/app_controllers/app_data_controller.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:get/get.dart';
import 'package:gfin/views/element/popup_confirm_follow.dart';
import 'package:gfin/views/element/popup_error.dart';
import 'package:gfin/views/element/popup_notify.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';

import '../../app/routes.dart';
import '../../controllers/home_controllers/category_controllers/category_controller.dart';
import '../../models/portfolio/portfolio.dart';

class CategoryItem extends StatefulWidget {
  const CategoryItem({
    this.data,
  });

  final Portfolio? data;

  @override
  _CategoryItemState createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  int get itemCount => isExpanded ? 8 : 4;
  int status = 1;
  CategoryController categoryController = Get.put(CategoryController());
  AppDataController appDataController = Get.find<AppDataController>();
  UserController userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();
  }

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotify(),
    );
  }

  void _showPopupConfirmFollow(int coin) {
    showDialog(
      context: context,
      builder: (context) => PopupConfirmFollow(
        title: 'Theo dõi danh mục',
        event: () => categoryController.handleFollowPortfolio(widget.data!.id),
        g_coin: coin,
      ),
    );
  }

  void _showPopupConfirmFollowIsExpired(String day) {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        title: 'Theo dõi danh mục',
        content: 'Danh mục còn hạn đến ngày ${day} nên theo dõi sẽ không mất gcoin!',
        event: () => categoryController.handleFollowPortfolio(widget.data!.id),
        textButton: 'Xác nhận',
      ),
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
          await categoryController.handleUnFollowPortfolio(widget.data!.id);
          categoryController.update();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              categoryController.handleGetItemPortFolio(widget.data!.id);
              Get.toNamed(Routes.categoryInfo);
            },
            child: Row(
              children: [
                Container(
                  clipBehavior: Clip.hardEdge,
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: widget.data?.image != null &&
                      widget.data!.image.isNotEmpty
                      ? Image.network(
                    widget.data!.image,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      'assets/images/ava1.png',
                    ),
                    fit: BoxFit.cover,
                  )
                      : Image.asset('assets/images/ava1.png'),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.data?.title ?? '',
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
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                  color: ColorApp.backgroundGrey3,
                                  borderRadius: BorderRadius.circular(2)
                              ),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: widget.data?.avg_profit_loss_txt ?? '',
                                      style: TextStyle(
                                          color: widget.data?.avg_profit_loss != null && widget.data!.avg_profit_loss == 0.0 ? ColorApp.colorYellow : (widget.data!.avg_profit_loss != null && widget.data!.avg_profit_loss > 0 ? ColorApp.colorGreen : ColorApp.colorRed),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                          letterSpacing: 0.2
                                      ),
                                    ),
                                    const TextSpan(
                                      text: '/7d',
                                      style: TextStyle(
                                          color: ColorApp.textGrey2,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                          letterSpacing: 0.2
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 4),
                            Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                  color: ColorApp.backgroundPurple,
                                  borderRadius: BorderRadius.circular(2)
                              ),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '${widget.data?.total_stock_symbols ?? '0'} mã',
                                      style: const TextStyle(
                                          color: ColorApp.main,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                          height: 1,
                                          letterSpacing: 0.2
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 4),
                            Container(
                                padding: EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                                decoration: BoxDecoration(
                                    color: Color.fromRGBO(232, 181, 14, 0.2),
                                    borderRadius: BorderRadius.circular(2),
                                    border: Border.all(width: 1, color: ColorApp.colorYellow)
                                ),
                                child:
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/star.svg',
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      widget.data!.avg_star.toString(),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                      ),
                                    )
                                  ],
                                )
                            )
                          ],
                        ),
                      )
                    ],
                  )
                ),
              ],
            ),
          )
        ),
        SizedBox(width: 8),
        SizedBox(
            height: 28,
            child:
            Obx(
                () {
                  bool checkAdmin = false;
                  if(widget.data?.owner_id == userController.userRes.value.data?.id) {
                    checkAdmin = true;
                  }

                  Color colorButton = categoryController.getButtonProperty(id: widget.data?.id, total: widget.data?.total_followers, limit: widget.data?.limit_followers, type: 'color', isAdmin: checkAdmin);
                  String iconButton = categoryController.getButtonProperty(id: widget.data?.id, total: widget.data?.total_followers, limit: widget.data?.limit_followers, type: 'icon', isAdmin: checkAdmin);
                  String textButton = categoryController.getButtonProperty(id: widget.data?.id, total: widget.data?.total_followers, limit: widget.data?.limit_followers, type: 'text', isAdmin: checkAdmin);
                  Color colorText = categoryController.getButtonProperty(id: widget.data?.id, total: widget.data?.total_followers, limit: widget.data?.limit_followers, type: 'colorText', isAdmin: checkAdmin);

                  return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        backgroundColor: colorButton,
                        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                      ),
                      onPressed: () {
                        if(checkAdmin) {
                          categoryController.handleGetItemPortFolio(widget.data!.id);
                          Get.toNamed(Routes.categoryInfo);
                        } else {
                          if(appDataController.appDataRes.value.data!.followingPortfolio.contains(widget.data!.id)) {
                            _showPopupConfirmUnFollow();
                          } else {
                            if(widget.data?.total_followers == widget.data?.limit_followers) {

                            } else {
                              if(appDataController.appDataRes.value.data!.expiredPortfolio[widget.data!.id] != null) {
                                _showPopupConfirmFollowIsExpired(appDataController.appDataRes.value.data!.expiredPortfolio[widget.data!.id]!);
                              } else {
                                if(userController.userRes.value.data!.g_points > widget.data!.fee) {
                                  _showPopupConfirmFollow(widget.data!.fee);
                                } else {
                                  showDialogError(error: 'Bạn không có đủ g_coin để theo dõi danh mục này!');
                                }
                              }
                              // categoryController.handleFollowPortfolio(widget.data!.id);
                            }
                          }
                        }
                      },
                      child: Row(
                        children: [
                          SvgPicture.asset(iconButton),
                          SizedBox(width: 6),
                          Text(
                            textButton,
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: -0.28,
                                height: 1,
                                color: colorText
                            ),
                          )
                        ],
                      )
                  );
                }
            )
        )
      ],
    );
  }
}

