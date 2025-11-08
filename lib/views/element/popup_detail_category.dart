import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_controllers/category_follow_controller.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:get/get.dart';

import '../../services/response/api_status.dart';
import '../../utils/colorApp.dart';


class PopupDetailCategory extends StatefulWidget {
  const PopupDetailCategory({super.key, required this.event, required this.stock, required this.portfolioId});

  final void Function() event;
  final dynamic stock;
  final int portfolioId;

  @override
  _PopupDetailCategoryState createState() => _PopupDetailCategoryState();
}

class _PopupDetailCategoryState extends State<PopupDetailCategory> {
  final ScrollController _scrollController = ScrollController();
  final CategoryFollowController categoryFollowController = Get.find<CategoryFollowController>();

  @override
  void initState() {
    super.initState();
    categoryFollowController.handleGetStockStatistic(widget.stock['id']);

    WidgetsBinding.instance.addPostFrameCallback((_) => _startScrolling());
  }

  void _startScrolling() async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll == 0) return;

    while (mounted) {
      await _scrollController.animateTo(
        maxScroll,
        duration: const Duration(seconds: 10),
        curve: Curves.easeInOut,
      );

      await Future.delayed(const Duration(seconds: 1));

      await _scrollController.animateTo(
        0,
        duration: const Duration(seconds: 10),
        curve: Curves.easeInOut,
      );

      await Future.delayed(const Duration(seconds: 1));
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return
      Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: width,
            // maxHeight: 257,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: SvgPicture.asset(
                        'assets/icons/icon-x.svg',
                      )
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      // flex: 191,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.stock['title'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              height: 1.5
                            ),
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              const Text(
                                'Hose:',
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.43,
                                  color: ColorApp.textGrey3
                                ),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: SingleChildScrollView(
                                  controller: _scrollController,
                                  scrollDirection: Axis.horizontal,
                                  physics: const NeverScrollableScrollPhysics(),
                                  child: Text(
                                    widget.stock['organ_name'],
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      height: 1.43,
                                    ),
                                  ),
                                )
                              )
                            ],
                          )
                        ],
                      )
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                        // flex: 100,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const SizedBox(
                                  width:  50,
                                  child: Text(
                                    'Giá:',
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1.43,
                                      color: ColorApp.textGrey3
                                    ),
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  widget.stock['current_value'],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w600,
                                    color: ColorApp.textGreen
                                  ),
                                )
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              children: [
                                SizedBox(
                                  width:  50,
                                  child: Text(
                                    'KHGD:',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        color: ColorApp.textGrey3
                                    ),
                                  ),
                                ),
                                SizedBox(width: 4),
                                Text(
                                  '${widget.stock['current_volume']}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.43,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              ],
                            )
                          ],
                        )
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  height: 2,
                  width: double.infinity,
                  color: ColorApp.borderColor9,
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: ColorApp.backgroundGrey10
                  ),
                  child: Obx(
                      () {
                        if(categoryFollowController.stockStatisticRes.value.status == Status.loading) {
                          return Center(
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        }
                        
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      const TextSpan(
                                        text: 'P/E',
                                        style: TextStyle(
                                            fontSize: 14,
                                            height: 1.43,
                                            color: ColorApp.textGrey3
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' ${categoryFollowController.stockStatisticRes.value.data?['pe']}',
                                        style: const TextStyle(
                                            fontSize: 14,
                                            height: 1.43,
                                            fontWeight: FontWeight.w500,
                                            color: ColorApp.textPrimary
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 12),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      const TextSpan(
                                        text: 'RSI',
                                        style: TextStyle(
                                            fontSize: 14,
                                            height: 1.43,
                                            color: ColorApp.textGrey3
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' ${categoryFollowController.stockStatisticRes.value.data?['rsi']}',
                                        style: const TextStyle(
                                            fontSize: 14,
                                            height: 1.43,
                                            fontWeight: FontWeight.w500,
                                            color: ColorApp.textPrimary
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(height: 6),
                            RichText(
                              text: TextSpan(
                                children: [
                                  const TextSpan(
                                    text: 'KLGD bình quân MA5',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        color: ColorApp.textGrey3
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' ${categoryFollowController.stockStatisticRes.value.data?['klgd_ma5']}',
                                    style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        fontWeight: FontWeight.w500,
                                        color: ColorApp.textPrimary
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 6),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '${categoryFollowController.stockStatisticRes.value.data?['profit_info']['quarter']}',
                                    style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        color: ColorApp.textGrey3
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' ${categoryFollowController.stockStatisticRes.value.data?['profit_info']['post_tax_profit']} (',
                                    style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        fontWeight: FontWeight.w500,
                                        color: ColorApp.textPrimary
                                    ),
                                  ),
                                  TextSpan(
                                    text: '${categoryFollowController.stockStatisticRes.value.data?['profit_info']['income_growth_txt']}',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        fontWeight: FontWeight.w500,
                                        color: categoryFollowController.stockStatisticRes.value.data?['profit_info']['income_growth'] > 0 ? ColorApp.textGreen : ColorApp.colorRed
                                    ),
                                  ),
                                  const TextSpan(
                                    text: ')',
                                    style: TextStyle(
                                        fontSize: 14,
                                        height: 1.43,
                                        fontWeight: FontWeight.w500,
                                        color: ColorApp.textPrimary
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        );
                      }
                  )
                  ,
                ),
                SizedBox(height: 16),
                ButtonPrimary(
                  title: 'Gửi khuyến nghị tới followers',
                  icon: 'assets/icons/share.svg',
                  height: 40,
                  event: widget.event,
                )
              ],
            ),
          ),
        ),
      );
  }

}