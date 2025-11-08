import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/configs/configs.dart';
import 'package:gfin/controllers/ai_controllers/category_edit_controller.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/history_controllers/history_controller.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_controller.dart';
import 'package:gfin/models/portfolio/portfolio.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:gfin/views/%20ranking_views/history_view.dart';
import 'package:gfin/views/element/popup_notify.dart';
import 'dart:math' as math;
import 'package:get/get.dart';
import 'package:gfin/views/element/popup_ranking.dart';
import 'package:gfin/views/element/popup_report.dart';
import 'package:gfin/views/widgets/show_dialog_error.dart';

import '../../app/routes.dart';
import '../../controllers/ai_controllers/category_delete_controller.dart';
import '../../controllers/app_controllers/app_data_controller.dart';
import '../../controllers/ranking_controllers/send_rate_controller.dart';
import '../../services/response/api_status.dart';
import '../element/category_follow_item.dart';
import '../element/popup_confirm_follow.dart';
import '../element/popup_error.dart';


class CategoryInfoViews extends StatefulWidget {
  @override
  _CategoryInfoViewsState createState() => _CategoryInfoViewsState();
}

class _CategoryInfoViewsState extends State<CategoryInfoViews>{
  CategoryController categoryController = Get.put(CategoryController());
  UserController userController = Get.put(UserController());
  AppDataController appDataController = Get.put(AppDataController());
  CategoryEditController categoryEditController = Get.put(CategoryEditController());
  final CategoryDeleteController categoryDeleteController = Get.put(CategoryDeleteController());
  final SendRateController sendRateController = Get.put(SendRateController());
  final HistoryController historyController = Get.put(HistoryController());


  int status = 4;
  bool isExpanded = false;
  bool showExpandButton = false;
  final GlobalKey _textKey = GlobalKey();

  int get itemCount => 8;

  List<Widget> items = List.generate(8, (index) => CategoryFollowItem(item: null,));

  @override
  void initState() {
    super.initState();

    // Load stock data when page initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      categoryController.loadStockData();
    });
  }

  void _showError(int stockId, int portFolioId) {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        image: 'assets/images/trash-bin-2.png',
        title: 'Xóa mã cố phiếu?',
        content: 'Bạn có chắc chắn muốn xóa mã này không?',
        event: () async => await categoryDeleteController.handlePortfolioDeleteFromUser(stockId, portFolioId),
      ),
    );
  }

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotify(),
    );
  }

  void _showHistory(dynamic portfolio, dynamic stock, bool checkFollow) {
    showDialog(
      context: context,
      builder: (context) => HistoryView(portfolio: portfolio, stock: stock, checkFollow: checkFollow,),
    );
  }

  void _showDeleteError(int id) {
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

  void _showDeleteError2(int id) {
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

  void _showPopupRanking(int id) {
    sendRateController.handleGetRateDetail(id);

    showDialog(
      context: context,
      builder: (context) => PopupRanking(id: id),
    );
  }

  void _showPopupReport(int id) {
    showDialog(
      context: context,
      builder: (context) => PopupReport(id: id),
    );
  }

  void _showPopupConfirmFollow(int coin, int id, bool checkAdmin) {
    showDialog(
      context: context,
      builder: (context) => PopupConfirmFollow(
        title: 'Theo dõi danh mục',
        event: () async {
          categoryController.updateButtonState(id, isFollowing: true, isAdmin: checkAdmin);
          await categoryController.handleFollowPortfolio(id);
        },
        g_coin: coin,
      ),
    );
  }

  void _showPopupConfirmFollowIsExpired(String day, int id, bool checkAdmin) {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        title: 'Theo dõi danh mục',
        content: 'Danh mục sẽ hết hạn vào ngày ${day} bạn có thể theo dõi danh mục này không mất gcoin!',
        event: () async {
          categoryController.updateButtonState(id, isFollowing: true, isAdmin: checkAdmin);
          await categoryController.handleFollowPortfolio(id);
        },
        textButton: 'Xác nhận',
      ),
    );
  }

  void _showPopupConfirmUnFollow(int id, bool checkAdmin) {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        title: 'Bỏ theo dõi danh mục',
        content: 'Bạn có muốn bỏ theo dõi danh mục này không. Nếu bỏ theo dõi mọi chi phí để theo dõi sẽ không thể hoàn lại!',
        textButton: 'Xác nhận',
        event: () async {
          categoryController.updateButtonState(id, isFollowing: false, isAdmin: checkAdmin);
          await categoryController.handleUnFollowPortfolio(id);
        },
      ),
    );
  }



  void _checkIfTextOverflows(String? text) {
    if (text == null || text.isEmpty) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _textKey.currentContext != null) {
        final RenderBox? renderBox = _textKey.currentContext!.findRenderObject() as RenderBox?;
        if (renderBox != null) {
          final textPainter = TextPainter(
            text: TextSpan(
              text: text,
              style: const TextStyle(fontSize: 14, letterSpacing: -0.28),
            ),
            maxLines: 6,
            textDirection: TextDirection.ltr,
          );
          textPainter.layout(maxWidth: renderBox.size.width);

          final bool shouldShowButton = textPainter.didExceedMaxLines;

          // Chỉ setState nếu giá trị thực sự thay đổi
          if (showExpandButton != shouldShowButton) {
            setState(() {
              showExpandButton = shouldShowButton;
            });
          }
        }
      }
    });
  }

  // Widget to build the stock list section
  Widget _buildStockListSection(bool checkAdmin, Portfolio portfolio) {

    return Obx(() {
      final stockData = categoryController.userStockRes.value.data?['data'] ?? [];
      final dayUpdate = categoryController.userStockRes.value.data?['latest_updated'];
      bool checkFollow = appDataController.appDataRes.value.data?.followingPortfolio != null && appDataController.appDataRes.value.data!.followingPortfolio.contains(categoryController.portFolioRes.value.data?['id']);

      if(categoryController.userStockRes.value.status == Status.loading) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Danh sách mã cổ phiếu',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.5
                          ),
                        ),
                        Visibility(
                            visible: checkAdmin || checkFollow,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 2),
                                Text('Cập nhật: ${dayUpdate}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    height: 1.3,
                                    color: ColorApp.textGrey2,
                                    letterSpacing: -0.24,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            )
                        ),
                      ],
                    )
                ),
                Visibility(
                    visible: checkAdmin,
                    child: SizedBox(
                      height: 32,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            backgroundColor: ColorApp.backgroundPurple,
                            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                          ),
                          onPressed: () {
                            Get.toNamed(Routes.categoryCreate, arguments: {
                              'stockAdd': true
                            });
                          },
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/icons/plus-3.svg'),
                              SizedBox(width: 6),
                              const Text('Thêm mã',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -0.28,
                                    height: 1,
                                    color: ColorApp.main
                                ),
                              )
                            ],
                          )
                      ),
                    )
                )
              ],
            ),
            SizedBox(height: 16),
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
          ],
        );
      }

      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Danh sách mã cổ phiếu',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1.5
                        ),
                      ),
                      Visibility(
                          visible: checkAdmin || checkFollow,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 2),
                              Text('Cập nhật: ${dayUpdate}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  height: 1.3,
                                  color: ColorApp.textGrey2,
                                  letterSpacing: -0.24,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          )
                      ),
                    ],
                  )
              ),
              Visibility(
                  visible: checkAdmin,
                  child: SizedBox(
                    height: 32,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          backgroundColor: ColorApp.backgroundPurple,
                          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                        ),
                        onPressed: () {
                          Get.toNamed(Routes.categoryCreate, arguments: {
                            'stockAdd': true,
                            'portFolioId': portfolio.id,
                            'stockIds': categoryController.stockIds,
                            'stockList': stockData,
                          });
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset('assets/icons/plus-3.svg'),
                            SizedBox(width: 6),
                            const Text('Thêm mã',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.28,
                                  height: 1,
                                  color: ColorApp.main
                              ),
                            )
                          ],
                        )
                    ),
                  )
              )
            ],
          ),
          SizedBox(height: 16),
          if(checkAdmin || checkFollow) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                        width: 60,
                        child: const Text(
                          'Mã CP',
                          style: TextStyle(
                              fontSize: 12,
                              height: 1
                          ),
                        )
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Giá hiện tại',
                      style: TextStyle(
                          fontSize: 12,
                          height: 1
                      ),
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
          ],
          if (checkAdmin || (checkFollow && stockData != null))
            ListView.builder(
              itemCount: stockData.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                if(checkAdmin) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Slidable(
                      endActionPane: ActionPane(
                        motion: const DrawerMotion(),
                        extentRatio: 0.257,
                        children: [
                          CustomSlidableAction(
                            padding: EdgeInsets.zero,
                            backgroundColor: Colors.transparent,
                            onPressed: (_) {},
                            child: GestureDetector(
                              onTap: () {
                                _showError(stockData[index]['id'], portfolio.id);
                              },
                              child: Container(
                                width: 80,
                                height: 40,
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: ColorApp.colorRed,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/trash.svg',
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      child: CategoryFollowItem(item: stockData[index], portfolioId: portfolio.id, checkAdmin: checkAdmin,),
                    ),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CategoryFollowItem(item: stockData[index], portfolioId: portfolio.id, checkAdmin: checkAdmin,),
                  );
                }
              },
            )
          else
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 16),
                Image.asset('assets/images/stock-market.png'),
                SizedBox(height: 8),
                const Text(
                    'Bạn cần theo dõi danh mục để xem được danh sách mã cố phiếu tiềm năng cũng như nhận được thông báo khuyến nghị sớm nhất từ chuyên gia.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 14,
                        letterSpacing: -0.28,
                        color: ColorApp.textGrey3
                    )
                ),
                SizedBox(height: 50),
              ],
            ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              scrolledUnderElevation: 0,
              centerTitle: true,
              backgroundColor: Colors.transparent,
              flexibleSpace: GetBuilder<CategoryController>(
                builder: (controller) {
                  final portfolioData = controller.portFolioRes.value.data;
                  if (portfolioData == null) {
                    return Container(
                      padding: EdgeInsets.fromLTRB(0, 5, 16, 0),
                      child: Row(
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              if (Navigator.canPop(context)) {
                                Get.back();
                              } else {
                                Get.offAllNamed(Routes.splashScreen);
                              }
                            },
                            icon: SvgPicture.asset('assets/icons/back.svg'),
                          ),
                          Expanded(child: Text('Loading...')),
                        ],
                      ),
                    );
                  }

                  Portfolio portfolio = Portfolio.fromMap(portfolioData);

                  bool checkAdmin = false;
                  if(controller.userPortFolioRes.value.data?['id'] == userController.userRes.value.data?.id) {
                    checkAdmin = true;
                  }

                  return Container(
                    padding: EdgeInsets.fromLTRB(0, 5, 16, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                            child: Row(
                              children: [
                                IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () {
                                      if (Navigator.canPop(context)) {
                                        Get.back();
                                      } else {
                                        Get.offAllNamed(Routes.splashScreen);
                                      }
                                    },
                                    icon: SvgPicture.asset(
                                      'assets/icons/back.svg',
                                    )
                                ),
                                Expanded(
                                    child: Text(
                                      portfolio.title,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        height: 1.6,
                                      ),
                                    )
                                ),
                                SizedBox(width: 24)
                              ],
                            )
                        ),
                        Row(
                          children: [
                            // GestureDetector(
                            //   onTap: _showPopup,
                            //   child: SvgPicture.asset(
                            //     'assets/icons/setting-4.svg',
                            //   ),
                            // ),
                            // SizedBox(width: 20),
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                                  ),
                                  backgroundColor: Colors.white,
                                  builder: (context) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Visibility(
                                          visible: checkAdmin,
                                          child: GestureDetector(
                                            onTap: () {
                                              Get.toNamed(Routes.categoryCreate, arguments: {
                                                'stockAdd': true
                                              });
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 56,
                                              alignment: Alignment.centerLeft,
                                              padding: EdgeInsets.all(16),
                                              decoration: const BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(width: 1, color: Color(0xFFE6E6E6))
                                                  )
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/icons/add-2.svg',
                                                  ),
                                                  const SizedBox(width: 8),
                                                  const Text(
                                                    'Tạo danh mục mới',
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        height: 1.57,
                                                        fontWeight: FontWeight.w500
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          )
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Get.back();
                                            Clipboard.setData(ClipboardData(text: '${Configs.baseUrl}/category-info?id=${portfolio.id}'));
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text('Đã copy link chia sẻ!')),
                                            );
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            height: 56,
                                            alignment: Alignment.centerLeft,
                                            padding: EdgeInsets.all(16),
                                            decoration: const BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(width: 1, color: Color(0xFFE6E6E6))
                                                )
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/icons/redo.svg',
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  'Chia sẻ danh mục',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      height: 1.57,
                                                      fontWeight: FontWeight.w500
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        Visibility(
                                          visible: checkAdmin,
                                          child: GestureDetector(
                                            onTap: () {
                                              categoryEditController.handleGetItemPortFolio(portfolio.id);
                                              categoryEditController.handleGetStockPortFolio(portfolio.id);

                                              Get.toNamed(Routes.categoryEdit, arguments: {
                                                'stockEdit': true,
                                                'portFolioId': portfolio.id,
                                                'stockIds': categoryController.stockIds,
                                                'stockList': categoryController.userStockRes.value.data?['data'],
                                              });
                                            },
                                            child: Container(
                                                width: double.infinity,
                                                height: 56,
                                                alignment: Alignment.centerLeft,
                                                padding: EdgeInsets.all(16),
                                                decoration: const BoxDecoration(
                                                    border: Border(
                                                        bottom: BorderSide(width: 1, color: Color(0xFFE6E6E6))
                                                    )
                                                ),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    SvgPicture.asset(
                                                      'assets/icons/edit-4.svg',
                                                    ),
                                                    const SizedBox(width: 8),
                                                    const Text(
                                                      'Chỉnh sửa danh mục',
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          height: 1.57,
                                                          fontWeight: FontWeight.w500
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                          )
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.pop(context);
                                            _showPopupReport(portfolio.id);
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            height: 56,
                                            alignment: Alignment.centerLeft,
                                            padding: EdgeInsets.all(16),
                                            decoration: const BoxDecoration(
                                                border: Border(
                                                    bottom: BorderSide(width: 1, color: Color(0xFFE6E6E6))
                                                )
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/icons/flag.svg',
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  'Báo cáo danh mục vi phạm',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      height: 1.57,
                                                      fontWeight: FontWeight.w500
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        Visibility(
                                          visible: checkAdmin,
                                          child: GestureDetector(
                                            onTap: () {
                                               if(portfolio.removed_in != '') {
                                                  showDialogError(error: 'Danh mục đang trong thời gian xóa!');
                                               } else {
                                                 if(portfolio.total_followers <= 0) {
                                                   _showDeleteError(portfolio.id);
                                                 } else {
                                                   _showDeleteError2(portfolio.id);
                                                 }
                                               }
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 56,
                                              alignment: Alignment.centerLeft,
                                              padding: EdgeInsets.all(16),
                                              decoration: const BoxDecoration(
                                                  border: Border(
                                                      bottom: BorderSide(width: 1, color: Color(0xFFE6E6E6))
                                                  )
                                              ),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/icons/trash-2.svg',
                                                  ),
                                                  const SizedBox(width: 8),
                                                  const Text(
                                                    'Xóa danh mục',
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        height: 1.57,
                                                        fontWeight: FontWeight.w500,
                                                        color: ColorApp.colorRed
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          )
                                        )
                                      ],
                                    );
                                  },
                                );
                              },
                              child: SvgPicture.asset(
                                'assets/icons/more.svg',
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                },
              )
              ,
            ),
            body: GetBuilder<CategoryController>(
              builder: (controller) {
                final portfolioData = controller.portFolioRes.value.data;

                if (portfolioData == null) {
                  return Center(child: CircularProgressIndicator());
                }

                Portfolio portfolio = Portfolio.fromMap(portfolioData);
                //check độ dài description
                _checkIfTextOverflows(portfolio.description);

                bool checkAdmin = false;
                if(controller.userPortFolioRes.value.data?['id'] == userController.userRes.value.data?.id) {
                  checkAdmin = true;
                }
                bool checkFollow = appDataController.appDataRes.value.data?.followingPortfolio != null && appDataController.appDataRes.value.data!.followingPortfolio.contains(categoryController.portFolioRes.value.data?['id']);

                Color colorButton = categoryController.buttonStates[portfolio.id]?['color'] ?? categoryController.getButtonProperty(id: portfolio.id, total: portfolio.total_followers, limit: portfolio.limit_followers, type: 'color', isAdmin: checkAdmin, isDetail: true);
                String iconButton = categoryController.buttonStates[portfolio.id]?['icon'] ?? categoryController.getButtonProperty(id: portfolio.id, total: portfolio.total_followers, limit: portfolio.limit_followers, type: 'icon', isAdmin: checkAdmin, isDetail: true);
                String textButton = categoryController.buttonStates[portfolio.id]?['text'] ?? categoryController.getButtonProperty(id: portfolio.id, total: portfolio.total_followers, limit: portfolio.limit_followers, type: 'text', isAdmin: checkAdmin, isDetail: true);
                Color colorText = categoryController.buttonStates[portfolio.id]?['colorText'] ?? categoryController.getButtonProperty(id: portfolio.id, total: portfolio.total_followers, limit: portfolio.limit_followers, type: 'colorText', isAdmin: checkAdmin, isDetail: true);

                return SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //avatar info
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(width: 1.5, color: ColorApp.colorPurple)
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                      child: Row(
                                        children: [
                                          Container(
                                            clipBehavior: Clip.hardEdge,
                                            width: 55,
                                            height: 55,
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8)
                                            ),
                                            child: portfolio.image.isNotEmpty
                                                ? Image.network(
                                              portfolio.image,
                                              width: 50,
                                              height: 50,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) => Image.asset(
                                                'assets/images/ava1.png',
                                                width: 50,
                                                height: 50,
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                                : Image.asset('assets/images/ava1.png', width: 50, height: 50, fit: BoxFit.cover,),
                                          ),
                                          SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  portfolio.title,
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.w600,
                                                      height: 1.5,
                                                      letterSpacing: -0.32
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () async {
                                                    await userController.handleGetUserDetail(categoryController.userPortFolioRes.value.data?['id']);

                                                    Get.toNamed('user-info', arguments: {
                                                      'isAdmin': false,
                                                      'userId': categoryController.userPortFolioRes.value.data?['id'],
                                                    });
                                                  },
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        categoryController.userPortFolioRes.value.data?['fullname'] ?? '',
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            height: 1,
                                                            fontWeight: FontWeight.w500,
                                                            color: ColorApp.main,
                                                            letterSpacing: -0.28
                                                        ),
                                                      ),
                                                      SizedBox(width: 4),
                                                      SvgPicture.asset(
                                                        'assets/icons/arrow-next-2.svg',
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 12)
                                        ],
                                      )
                                  ),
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
                                          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                        ),
                                        onPressed: () async {
                                          if(checkAdmin) {
                                            categoryEditController.handleGetItemPortFolio(portfolio.id);
                                            categoryEditController.handleGetStockPortFolio(portfolio.id);

                                            Get.toNamed(Routes.categoryEdit, arguments: {
                                              'stockEdit': true,
                                              'portFolioId': portfolio.id,
                                              'stockIds': categoryController.stockIds,
                                              'stockList': categoryController.userStockRes.value.data?['data'],
                                            });
                                          } else {
                                            if(appDataController.appDataRes.value.data?.followingPortfolio != null && appDataController.appDataRes.value.data!.followingPortfolio.contains(portfolio.id)) {
                                              _showPopupConfirmUnFollow(portfolio.id, checkAdmin);
                                            } else {
                                              if(portfolio.total_followers == portfolio.limit_followers) {

                                              } else {
                                                if(appDataController.appDataRes.value.data!.expiredPortfolio[portfolio.id] != null) {
                                                  _showPopupConfirmFollowIsExpired(appDataController.appDataRes.value.data!.expiredPortfolio[portfolio.id]!, portfolio.id, checkAdmin);
                                                } else {
                                                  if(userController.userRes.value.data!.g_points > portfolio.fee) {
                                                    _showPopupConfirmFollow(portfolio.fee, portfolio.id, checkAdmin);
                                                  } else {
                                                    showDialogError(error: 'Bạn không có đủ g_coin để theo dõi danh mục này!');
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        },
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(iconButton),
                                            SizedBox(width: 6),
                                            Text(textButton,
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
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              IntrinsicHeight(
                                child: Row(
                                  children: [
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: ColorApp.backgroundGrey7
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text('Followers',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  height: 1.5,
                                                  letterSpacing: -0.24,
                                                  color: ColorApp.textGrey2,
                                                ),
                                              ),
                                              SizedBox(height: 2),
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: '${portfolio.total_followers} / ',
                                                      style: const TextStyle( 
                                                          color: ColorApp.textPrimary,
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w600,
                                                          height: 1.43,
                                                          letterSpacing: -0.28
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: '/ ${portfolio.limit_followers}',
                                                      style: const TextStyle(
                                                          color: ColorApp.textGrey2,
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w600,
                                                          height: 1.43,
                                                          letterSpacing: -0.28
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 4),
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: ColorApp.backgroundGrey7
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text('Phí hàng tháng',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  height: 1.5,
                                                  letterSpacing: -0.24,
                                                  color: ColorApp.textGrey2,
                                                ),
                                              ),
                                              SizedBox(height: 2),
                                              Container(
                                                alignment: Alignment.bottomLeft,
                                                height: 20,
                                                child: Row(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      '${portfolio.fee}',
                                                      style: const TextStyle(
                                                          color: ColorApp.textPrimary,
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w600,
                                                          height: 1.43,
                                                          letterSpacing: -0.28
                                                      ),
                                                    ),
                                                    SizedBox(width: 4.17),
                                                    SvgPicture.asset(
                                                      'assets/icons/coin.svg',
                                                    )
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        )
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(height: 4),
                              IntrinsicHeight(
                                child: Row(
                                  children: [
                                    Expanded(
                                        flex: 1,
                                        child: GestureDetector(
                                          onTap: () {
                                            if(!checkAdmin) {
                                              _showPopupRanking(portfolio.id);
                                            }
                                          },
                                          child: Container(
                                            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                color: ColorApp.backgroundGrey7
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                const Text('Đánh giá',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    height: 1.5,
                                                    letterSpacing: -0.24,
                                                    color: ColorApp.textGrey2,
                                                  ),
                                                ),
                                                SizedBox(height: 2),
                                                Container(
                                                  alignment: Alignment.center,
                                                  height: 20,
                                                  child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      Obx(
                                                        () => Text(
                                                          sendRateController.sendRateRes.value.data?['avg_star'].toString() ?? portfolio.avg_star.toString(),
                                                          style: const TextStyle(
                                                              color: ColorApp.textPrimary,
                                                              fontSize: 14,
                                                              fontWeight: FontWeight.w600,
                                                              height: 1.43,
                                                              letterSpacing: -0.28
                                                          ),
                                                        )
                                                      ),
                                                      SizedBox(width: 4.17),
                                                      Obx(
                                                          () => Container(
                                                            child: Row(
                                                              children: List.generate(5, (index) {
                                                                double starValue = index + 1;
                                                                double star = sendRateController.sendRateRes.value.data?['avg_star'].toDouble() ?? portfolio.avg_star;

                                                                if (star >= starValue) {
                                                                  // Sao đầy
                                                                  return Row(
                                                                    children: [
                                                                      SvgPicture.asset('assets/icons/star-2.svg'),
                                                                      const SizedBox(width: 2),
                                                                    ],
                                                                  );
                                                                } else if (star + 0.5 >= starValue) {
                                                                  // Sao nửa
                                                                  return Row(
                                                                    children: [
                                                                      SvgPicture.asset('assets/icons/star-3.svg'),
                                                                      const SizedBox(width: 2),
                                                                    ],
                                                                  );
                                                                } else {
                                                                  // Sao rỗng
                                                                  return Row(
                                                                    children: [
                                                                      SvgPicture.asset('assets/icons/star-un.svg'),
                                                                      const SizedBox(width: 2),
                                                                    ],
                                                                  );
                                                                }
                                                              }),
                                                            ),
                                                          )
                                                      ),
                                                      SizedBox(width: 4),
                                                      // const Text(
                                                      //   '(234)',
                                                      //   style: TextStyle(
                                                      //     color: ColorApp.colorYellow,
                                                      //     fontSize: 12,
                                                      //     fontWeight: FontWeight.w500,
                                                      //     height: 1.33,
                                                      //   ),
                                                      // ),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        )
                                    ),
                                    SizedBox(width: 4),
                                    Expanded(
                                        flex: 1,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: ColorApp.backgroundGrey7
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text('Trạng thái',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  height: 1.5,
                                                  letterSpacing: -0.24,
                                                  color: ColorApp.textGrey2,
                                                ),
                                              ),
                                              SizedBox(height: 2),
                                              Container(
                                                height: 20,
                                                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                                decoration: BoxDecoration(
                                                    color: portfolio.status == 0 ? ColorApp.colorYellow : ColorApp.colorRed,
                                                    borderRadius: BorderRadius.circular(16)
                                                ),
                                                child: Text(
                                                  portfolio.status == 0 ? 'CHƯA CHỐT' : 'ĐÃ CHỐT',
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
                                          ),
                                        )
                                    )
                                  ],
                                ),
                              ),
                              Visibility(
                                  visible: checkAdmin,
                                  child: GestureDetector(
                                    onTap: () {
                                      Get.toNamed(Routes.categoryCreate);
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(top: 4),
                                      padding: EdgeInsets.all(6),
                                      height: 30,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                          color: ColorApp.backgroundPurple,
                                          borderRadius: BorderRadius.circular(8)
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            'assets/icons/plus-3.svg',
                                          ),
                                          SizedBox(width: 4),
                                          const Text(
                                              'Tạo danh mục mới',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: ColorApp.main,
                                                  letterSpacing: -0.2
                                              )
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                              ),
                              SizedBox(height: 16),
                              Container(
                                width: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Mô tả: ',
                                      style: TextStyle(
                                          fontSize: 14,
                                          letterSpacing: -0.28,
                                          color: ColorApp.textGrey3
                                      ),
                                    ),
                                    Text(
                                      key: _textKey,
                                      portfolio.description,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        letterSpacing: -0.28,
                                      ),
                                      maxLines: isExpanded ? null : 6,
                                      overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                                    ),

                                    if(showExpandButton) ...[
                                      SizedBox(height: 19),
                                      GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              isExpanded = !isExpanded;
                                            });
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(isExpanded ? 'Rút gọn' : 'Xem thêm',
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
                                                  'assets/icons/arrow-down-3.svg',
                                                ),
                                              ),
                                            ],
                                          )
                                      )
                                    ]
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        //Thông kê view
                        Container(
                          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                          margin: EdgeInsets.only(bottom: 16),
                          width: double.infinity,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(width: 1.5, color: ColorApp.colorPurple)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Thống kê',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.36,
                                    height: 1.5
                                ),
                              ),
                              const SizedBox(height: 8),
                              Obx(
                                () => Column(
                                  children: List.generate((categoryController.statisticals1.value.length / 2).ceil(), (rowIndex) {
                                    return Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: List.generate(2, (colIndex) {
                                        int boxIndex = rowIndex * 2 + colIndex;
                                        if (boxIndex == categoryController.statisticals1.value.length) return Expanded(flex: 1, child: SizedBox());
                                        return Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 24, 8),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(categoryController.statisticals1.value[boxIndex]['number'].toString(),
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w600,
                                                          letterSpacing: -0.28,
                                                          height: 1.43,
                                                          color: categoryController.statisticals1.value[boxIndex]['type'] == 1 ? ColorApp.textPrimary : (categoryController.statisticals1.value[boxIndex]['type'] == 2 ? ColorApp.textGreen : ColorApp.colorRed)
                                                      )
                                                  ),
                                                  SizedBox(height: 2),
                                                  Text(categoryController.statisticals1.value[boxIndex]['title'],
                                                      style: const TextStyle(
                                                          fontSize: 14,
                                                          letterSpacing: -0.28,
                                                          height: 1.43,
                                                          color: ColorApp.textGrey2
                                                      )
                                                  ),
                                                ],
                                              ),
                                            )

                                        );
                                      }),
                                    );
                                  })
                                )
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: double.infinity,
                                color: ColorApp.colorPurple,
                                height: 1,
                              ),
                              const SizedBox(height: 16),
                              Obx(
                                      () => Column(
                                      children: List.generate((categoryController.statisticals2.value.length / 2).ceil(), (rowIndex) {
                                        return Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: List.generate(2, (colIndex) {
                                            int boxIndex = rowIndex * 2 + colIndex;
                                            if (boxIndex == categoryController.statisticals2.value.length) return Expanded(flex: 1, child: SizedBox());
                                            return Expanded(
                                                flex: 1,
                                                child: Padding(
                                                  padding: colIndex == 1 ? EdgeInsets.only(bottom: 8) : EdgeInsets.fromLTRB(0, 0, 24, 8),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text(categoryController.statisticals2.value[boxIndex]['code'],
                                                              style: const TextStyle(
                                                                fontSize: 14,
                                                                fontWeight: FontWeight.w600,
                                                                letterSpacing: -0.28,
                                                                height: 1.43,
                                                              )
                                                          ),
                                                          Text(categoryController.statisticals2.value[boxIndex]['number'],
                                                              style: TextStyle(
                                                                  fontSize: 14,
                                                                  fontWeight: FontWeight.w600,
                                                                  letterSpacing: -0.28,
                                                                  height: 1.43,
                                                                  color: categoryController.statisticals2.value[boxIndex]['type'] == 1 ? ColorApp.textPrimary : (categoryController.statisticals1.value[boxIndex]['type'] == 2 ? ColorApp.textGreen : ColorApp.colorRed)
                                                              )
                                                          )
                                                        ],
                                                      ),
                                                      SizedBox(height: 2),
                                                      Text(categoryController.statisticals2.value[boxIndex]['title'],
                                                          style: const TextStyle(
                                                              fontSize: 14,
                                                              letterSpacing: -0.28,
                                                              height: 1.43,
                                                              color: ColorApp.textGrey2
                                                          )
                                                      ),
                                                    ],
                                                  ),
                                                )

                                            );
                                          }),
                                        );
                                      })
                                  )
                              ),
                            ],
                          ),
                        ),
                        //Cảnh báo view
                        Visibility(
                            visible: portfolio.removed_in != '' && portfolio.removed_in != null ? true : false,
                            child: Container(
                              padding: EdgeInsets.all(16),
                              margin: EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                  color: ColorApp.backgroundRed2,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(width: 1.5, color: ColorApp.colorRed)
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(top: 4),
                                    child: SvgPicture.asset(
                                      'assets/icons/info.svg',
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Danh mục ${portfolio.title} sẽ tạm dừng kể từ ngày',
                                              style: const TextStyle(
                                                  color: ColorApp.colorRed,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.43,
                                                  letterSpacing: -0.28
                                              ),
                                            ),
                                            TextSpan(
                                              text: ' ${portfolio.removed_in} ',
                                              style: const TextStyle(
                                                color: ColorApp.colorRed,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.28,
                                                height: 1.43,
                                              ),
                                            ),
                                            const TextSpan(
                                              text: '(30 ngày kể từ ngày quyết định xóa). Quyền lợi của bạn vẫn được đảm bảo trong thời gian này.',
                                              style: TextStyle(
                                                color: ColorApp.colorRed,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: -0.28,
                                                height: 1.43,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                  ),

                                ],
                              ),
                            )
                        ),
                        //Hiệu quả view
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(width: 1.5, color: ColorApp.colorPurple)
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Hiệu quả',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.36,
                                        height: 1.5
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      bool checkFollow = appDataController.appDataRes.value.data?.followingPortfolio != null && appDataController.appDataRes.value.data!.followingPortfolio.contains(categoryController.portFolioRes.value.data?['id']);

                                      historyController.handleGetHistoryPortfolio(portfolio.id, '');
                                      historyController.handleGetStockHistory(portfolio.id, '');
                                      _showHistory(portfolio, categoryController.userStockRes.value.data?['data'], checkFollow);
                                    },
                                    child: const Text(
                                      'Lịch sử lãi/lỗ',
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: -0.36,
                                          height: 1.5,
                                          color: ColorApp.main
                                      ),
                                    ),
                                  )

                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Số mã lãi/năm:',
                                    style: TextStyle(
                                        fontSize: 14,
                                        letterSpacing: -0.36,
                                        height: 1,
                                        color: ColorApp.textGrey3
                                    ),
                                  ),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: portfolio.effectives?['amount_profit_stocks'],
                                          style: const TextStyle(
                                              color: ColorApp.textGreen,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              height: 1,
                                              letterSpacing: -0.28
                                          ),
                                        ),
                                        TextSpan(
                                          text: '/${portfolio.total_stock_symbols}',
                                          style: const TextStyle(
                                              color: ColorApp.textPrimary,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              height: 1,
                                              letterSpacing: -0.28
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        const Text(
                                          '1M',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: ColorApp.textPrimary,
                                              letterSpacing: -0.24,
                                              height: 1
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        SvgPicture.asset(
                                          'assets/icons/arrow-up.svg',
                                          width: 12,
                                        ),
                                        SizedBox(width: 2),
                                        Text(
                                          portfolio.effectives!['1_month']!,
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: ColorApp.textGreen,
                                              letterSpacing: -0.24,
                                              height: 1
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        const Text(
                                          '3M',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: ColorApp.textPrimary,
                                              letterSpacing: -0.24,
                                              height: 1
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        SvgPicture.asset(
                                          'assets/icons/arrow-up.svg',
                                          width: 12,
                                        ),
                                        SizedBox(width: 2),
                                        Text(
                                          portfolio.effectives!['3_month']!,
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: ColorApp.textGreen,
                                              letterSpacing: -0.24,
                                              height: 1
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        const Text(
                                          '1Y',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: ColorApp.textPrimary,
                                              letterSpacing: -0.24,
                                              height: 1
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        SvgPicture.asset(
                                          'assets/icons/arrow-up.svg',
                                          width: 12,
                                        ),
                                        SizedBox(width: 2),
                                        Text(
                                          portfolio.effectives!['1_year']!,
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: ColorApp.textGreen,
                                              letterSpacing: -0.24,
                                              height: 1
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        //Danh sách mã với loading riêng biệt
                        _buildStockListSection(checkAdmin, portfolio),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              },
            ),
        )
    );
  }
}