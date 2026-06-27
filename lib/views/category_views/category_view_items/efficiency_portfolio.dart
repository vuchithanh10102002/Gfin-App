import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_efficiency_controller.dart';

import '../../../controllers/home_controllers/category_views/portfolio_create_controller.dart';
import '../../../services/response/api_status.dart';
import '../../../utils/colorApp.dart';

class EfficiencyPortfolio extends StatefulWidget {
  const EfficiencyPortfolio({super.key});

  @override
  _EfficiencyPortfolioState createState() => _EfficiencyPortfolioState();
}

class _EfficiencyPortfolioState extends State<EfficiencyPortfolio> with SingleTickerProviderStateMixin {
  final PortfolioEfficiencyController portfolioEfficiencyController = Get.put(PortfolioEfficiencyController());
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _iconTurns = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Load data ngay khi widget được khởi tạo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      portfolioEfficiencyController.fetchPortfolioEfficiency();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<dynamic> _getEfficiencyPortfolios() {
    final data = portfolioEfficiencyController.efficiencyRes.value.data;
    if (data != null && data['portfolios'] != null) {
      return List<dynamic>.from(data['portfolios']);
    }
    return [];
  }

  int _getEfficiencyItemCount() {
    final portfolios = _getEfficiencyPortfolios();
    final hasMore = portfolioEfficiencyController.efficiencyHasMore;
    final isLoading = portfolioEfficiencyController.isLoadingMoreEfficiency;

    return portfolios.length + ((hasMore || isLoading) ? 1 : 0);
  }

  bool _isEfficiencyLoadingIndex(int index) {
    final portfolios = _getEfficiencyPortfolios();
    final hasMore = portfolioEfficiencyController.efficiencyHasMore;
    final isLoading = portfolioEfficiencyController.isLoadingMoreEfficiency;

    return index == portfolios.length && (hasMore || isLoading);
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12), color: Colors.white),
      child: Material(
        color: Colors.transparent,
        child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          listTileTheme: const ListTileThemeData(
            contentPadding: EdgeInsets.zero,
            horizontalTitleGap: 0,
            minLeadingWidth: 0,
            minVerticalPadding: 0,
            minTileHeight: 40,
            dense: true,
          ),
        ),
        child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            childrenPadding: EdgeInsets.zero,
            collapsedBackgroundColor: Colors.transparent,
            backgroundColor: Colors.transparent,
            onExpansionChanged: (expanded) {
              setState(() {
                _isExpanded = expanded;
              });
              expanded ? _controller.forward() : _controller.reverse();

              // Refresh data khi expand
              if (expanded) {
                portfolioEfficiencyController.fetchPortfolioEfficiency(loadMore: false);
              }
            },
            trailing: RotationTransition(
              turns: _iconTurns,
              child: SvgPicture.asset('assets/icons/arrow-down-2.svg',
                  width: 24),
            ),
            title: Row(
              children: [
                SvgPicture.asset('assets/icons/chart.svg'),
                SizedBox(width: 8),
                Text(
                  'Hiệu suất danh mục'.toUpperCase(),
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.3),
                )
              ],
            ),
            children: [
              SizedBox(height: 16),
              // Summary stats
              Obx(() {
                final efficiencyData = portfolioEfficiencyController.efficiencyRes.value.data;

                return Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          width: 1.5, color: ColorApp.colorPurple)),
                  child: IntrinsicHeight(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  const Text('Tổng số followers',
                                      style: TextStyle(
                                          fontSize: 12,
                                          letterSpacing: -0.24,
                                          color: ColorApp.textGrey2)),
                                  const SizedBox(height: 2),
                                  Text(
                                      (efficiencyData?['total_followers'] ?? 0).toString(),
                                      style: const TextStyle(
                                          fontSize: 14,
                                          letterSpacing: -0.24,
                                          fontWeight: FontWeight.w600)),
                                ],
                              )),
                          const SizedBox(width: 12),
                          Container(
                            width: 1,
                            height: double.infinity,
                            color: ColorApp.borderColor5,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  const Text('Lãi/lỗ bình quân',
                                      style: TextStyle(
                                          fontSize: 12,
                                          letterSpacing: -0.24,
                                          color: ColorApp.textGrey2)),
                                  const SizedBox(height: 2),
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        (efficiencyData?['total_avg_profit_loss'] ?? 0) > 0
                                            ? 'assets/icons/arrow-up.svg'
                                            : 'assets/icons/arrow-down-7.svg',
                                        width: 12,
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        efficiencyData?['total_avg_profit_loss_txt'] ?? '0%',
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: (efficiencyData?['total_avg_profit_loss'] ?? 0) > 0
                                                ? ColorApp.textGreen
                                                : ColorApp.colorRed,
                                            letterSpacing: -0.28,
                                            height: 1.43),
                                      ),
                                    ],
                                  )
                                ],
                              )),
                        ],
                      )),
                );
              }),
              SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Danh mục',
                    style:
                    TextStyle(fontSize: 12, color: ColorApp.textGrey2),
                  ),
                  Text(
                    'Người theo dõi',
                    style:
                    TextStyle(fontSize: 12, color: ColorApp.textGrey2),
                  )
                ],
              ),
              SizedBox(height: 8),
              // Efficiency list với load more
              SizedBox(
                height: 184,
                child: Obx(() {
                  final apiResponse = portfolioEfficiencyController.efficiencyRes.value;

                  final portfolios = _getEfficiencyPortfolios();
                  if (apiResponse.status == Status.loading && portfolios.isEmpty) {
                    return Container(
                      height: 184,
                      child: const Center(
                        child: CircularProgressIndicator(color: ColorApp.main),
                      ),
                    );
                  }

                  if (apiResponse.status == Status.error) {
                    return Container(
                      height: 184,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Có lỗi xảy ra: ${apiResponse.message}',
                              style: TextStyle(color: ColorApp.textGrey2),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () => portfolioEfficiencyController.refreshEfficiencyData(),
                              child: Text('Thử lại'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (portfolios.isEmpty) {
                    return Container(
                      height: 184,
                      child: const Center(
                        child: Text(
                          'Không có dữ liệu hiệu suất',
                          style: TextStyle(color: ColorApp.textGrey2),
                        ),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => portfolioEfficiencyController.refreshEfficiencyData(),
                    child: ListView.builder(
                      controller: portfolioEfficiencyController.efficiencyScrollController,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      physics: AlwaysScrollableScrollPhysics(),
                      itemCount: _getEfficiencyItemCount(),
                      itemBuilder: (context, index) {
                        if (_isEfficiencyLoadingIndex(index)) {
                          return Container(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: portfolioEfficiencyController.efficiencyHasMore
                                ? const Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: ColorApp.main,
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                                : const Center(
                              child: Text(
                                'Đã tải hết dữ liệu',
                                style: TextStyle(
                                  color: ColorApp.textGrey2,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          );
                        }

                        final item = portfolios[index];

                        return Container(
                          padding: EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['title'] ?? '',
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: -0.28),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    RichText(
                                      textAlign: TextAlign.left,
                                      text: TextSpan(
                                        children: [
                                          const TextSpan(
                                            text: '% Lãi BQ: ',
                                            style: TextStyle(
                                                color: ColorApp.textGrey2,
                                                fontSize: 14,
                                                letterSpacing: -0.28,
                                                height: 1.43),
                                          ),
                                          TextSpan(
                                            text: item['avg_profit_loss_txt'] ?? '0%',
                                            style: TextStyle(
                                                color: (item['avg_profit_loss'] ?? 0) > 0
                                                    ? ColorApp.textGreen
                                                    : ColorApp.colorRed,
                                                fontSize: 14,
                                                letterSpacing: -0.28,
                                                height: 1.43),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    (item['total_followers'] ?? 0).toString(),
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        letterSpacing: -0.28),
                                  ),
                                  Text(
                                    '+${item['new_followers_in_7_day'] ?? 0}/7d',
                                    style: const TextStyle(
                                        color: ColorApp.textGrey2,
                                        fontSize: 14,
                                        letterSpacing: -0.28,
                                        height: 1.43),
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }),
              ),
            ]),
        ),
      ),
    );
  }
}