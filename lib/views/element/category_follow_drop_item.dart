import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_views/portfolio_follow_controller.dart';
import 'package:gfin/utils/colorApp.dart';
import 'dart:math' as math;
import 'package:get/get.dart';

import '../../services/response/api_status.dart';
import '../widgets/button_primary.dart';
import 'category_follow_item.dart';
import 'countdown.dart';

class CategoryFollowDropItem extends StatefulWidget {
  final dynamic item;

  const CategoryFollowDropItem({
    super.key,
    required this.item,
  });

  @override
  State<CategoryFollowDropItem> createState() => _CategoryFollowDropItemState();
}

class _CategoryFollowDropItemState extends State<CategoryFollowDropItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _iconTurns;
  late final PortfolioFollowController portfolioFollowController;
  final ExpansionTileController _expansionTileController = ExpansionTileController();

  bool isExpanded = false;
  bool _isLoading = false;
  List<dynamic> _stockData = [];

  @override
  void initState() {
    super.initState();
    _initializeControllers();

    // Load data khi widget được tạo
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initData();
    });
  }

  void _initializeControllers() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _iconTurns = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Tìm controller hiện có
    try {
      portfolioFollowController = Get.find<PortfolioFollowController>();
    } catch (e) {
      portfolioFollowController = Get.put(PortfolioFollowController(), permanent: false);
    }
  }

  Future<void> _initData() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final itemId = widget.item['id'];
      if (itemId != null) {
        await portfolioFollowController.fetchGetStockPortfolioById(itemId);

        // Lưu data vào local state để tránh phụ thuộc vào Obx
        final response = portfolioFollowController.portFolioStockRes.value;
        if (response.data != null) {
          _stockData = List.from(response.data!);
        }
      }
    } catch (e) {
      if (mounted) {
        debugPrint('Error loading portfolio data: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAvatar() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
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
    );
  }

  Widget _buildUserInfo() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.item['title'] ?? 'Unknown',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.32,
              height: 1.44,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '${widget.item['total_followers'] ?? 0}',
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1,
                      letterSpacing: -0.24,
                      color: ColorApp.textGrey2,
                    ),
                  ),
                  const SizedBox(width: 4),
                  SvgPicture.asset('assets/icons/following.svg'),
                ],
              ),
              const SizedBox(width: 16),
              Text(
                '${widget.item['total_stock_symbols'] ?? 0} mã',
                style: const TextStyle(
                  fontSize: 12,
                  height: 1,
                  letterSpacing: -0.24,
                  color: ColorApp.textGrey2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return IntrinsicHeight(
      child: Row(
        children: [
          _buildStatColumn(
            title: 'Tỷ lệ lãi/lỗ BQ',
            value: _getAverageProfitLossText(),
            valueColor: _getProfitLossColor(),
            hasRightBorder: true,
          ),
          _buildStatColumn(
            title: 'Phí hàng tháng',
            value: '${widget.item['fee'] ?? 0}',
            hasIcon: true,
            hasRightBorder: true,
            hasLeftBorder: true,
          ),
          _buildStatColumn(
            title: 'Trạng thái',
            value: widget.item['status'] == 0 ? 'CHƯA CHỐT' : 'ĐÃ CHỐT',
            isStatus: true,
            hasLeftBorder: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn({
    required String title,
    required String value,
    Color? valueColor,
    bool hasIcon = false,
    bool hasRightBorder = false,
    bool hasLeftBorder = false,
    bool isStatus = false,
  }) {
    return Container(
      padding: EdgeInsets.only(
        right: hasRightBorder ? 12 : 0,
        left: hasLeftBorder ? 12 : 0,
      ),
      decoration: hasRightBorder
          ? const BoxDecoration(
        border: Border(
          right: BorderSide(width: 1, color: ColorApp.borderColor5),
        ),
      )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              height: 1,
              color: ColorApp.textGrey2,
              letterSpacing: -0.24,
            ),
          ),
          const SizedBox(height: 4),
          if (isStatus)
            _buildStatusChip(value)
          else if (hasIcon)
            _buildValueWithIcon(value)
          else
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                height: 1.43,
                fontWeight: FontWeight.w600,
                color: valueColor ?? Colors.black,
                letterSpacing: -0.24,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    final isNotFinished = widget.item['status'] == 0;
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: isNotFinished ? ColorApp.colorYellow : ColorApp.colorRed,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status,
        style: const TextStyle(
          fontSize: 10,
          letterSpacing: 0.4,
          color: Colors.white,
          fontWeight: FontWeight.w500,
          height: 1.2,
        ),
      ),
    );
  }

  Widget _buildValueWithIcon(String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.43,
          ),
        ),
        const SizedBox(width: 4),
        SvgPicture.asset('assets/icons/coin.svg'),
      ],
    );
  }

  String _getAverageProfitLossText() {
    final avgProfitLossText = widget.item['avg_profit_loss_txt'];
    return (avgProfitLossText != null && avgProfitLossText.isNotEmpty)
        ? avgProfitLossText
        : '0.0%';
  }

  Color _getProfitLossColor() {
    final avgProfitLoss = widget.item['avg_profit_loss'] ?? 0;
    final profitLossPercent = widget.item['profit_loss_percent'] ?? 0;

    if (avgProfitLoss == 0) return ColorApp.colorYellow;
    return profitLossPercent > 0 ? ColorApp.colorGreen : ColorApp.colorRed;
  }

  Widget _buildStockHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Row(
          children: [
            SizedBox(
              width: 60,
              child: Text(
                'Mã CP',
                style: TextStyle(fontSize: 12, height: 1),
              ),
            ),
            SizedBox(width: 12),
            Text(
              'Giá hiện tại',
              style: TextStyle(fontSize: 12, height: 1),
            ),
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
        ),
      ],
    );
  }

  Widget _buildStockList() {
    if (_isLoading) {
      return const SizedBox(
        height: 100,
        child: Center(
          child: CircularProgressIndicator(color: ColorApp.main),
        ),
      );
    }

    if (_stockData.isEmpty) {
      return const SizedBox(
        height: 100,
        child: Center(
          child: Text(
            'Không có dữ liệu cổ phiếu',
            style: TextStyle(
              fontSize: 14,
              color: ColorApp.textGrey2,
            ),
          ),
        ),
      );
    }

    // Hiển thị tất cả stock data mà không có loadmore
    return ListView.separated(
      key: ValueKey('stock_list_${widget.item['id']}'),
      padding: EdgeInsets.zero,
      itemCount: _stockData.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        if (index >= _stockData.length) return const SizedBox.shrink();

        final stockItem = _stockData[index];
        if (stockItem == null) return const SizedBox.shrink();

        // Tạo stable key
        final stockId = stockItem['id']?.toString() ?? 'stock_$index';
        final portfolioId = widget.item['id']?.toString() ?? 'portfolio';
        final stableKey = 'stock_${portfolioId}_${stockId}_$index';

        return CategoryFollowItem(
          key: ValueKey(stableKey),
          item: stockItem,
        );
      },
    );
  }

  Widget _buildActionButtons() {
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: () {
        if (isExpanded) {
          _expansionTileController.collapse();
        } else {
          _expansionTileController.expand();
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
              letterSpacing: -0.28,
            ),
          ),
          const SizedBox(width: 4),
          Transform.rotate(
            angle: isExpanded ? math.pi : 0,
            child: SvgPicture.asset('assets/icons/arrow-down-2.svg'),
          ),
        ],
      ),
    );
    // return Row(
    //   children: [
    //     Expanded(
    //       child: ,
    //     ),
    //     const SizedBox(width: 16),
    //     Expanded(
    //       child: ButtonPrimary(
    //         event: () {
    //           // TODO: Implement quick order functionality
    //         },
    //         title: 'Đặt lệnh nhanh',
    //         height: 40,
    //       ),
    //     ),
    //   ],
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: Column(
        children: [
          Theme(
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
              controller: _expansionTileController,
              tilePadding: EdgeInsets.zero,
              childrenPadding: EdgeInsets.zero,
              collapsedBackgroundColor: Colors.transparent,
              backgroundColor: Colors.transparent,
              onExpansionChanged: (expanded) {
                setState(() {
                  isExpanded = expanded;
                });
                expanded ? _controller.forward() : _controller.reverse();
              },
              trailing: RotationTransition(
                turns: _iconTurns,
                child: SvgPicture.asset(
                  'assets/icons/arrow-down-2.svg',
                  width: 24,
                ),
              ),
              title: Column(
                children: [
                  Row(
                    children: [
                      _buildAvatar(),
                      const SizedBox(width: 12),
                      _buildUserInfo(),
                    ],
                  ),
                ],
              ),
              children: [
                const SizedBox(height: 16),
                _buildStatsSection(),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Colors.black.withOpacity(0.1),
                        width: 1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildStockHeader(),
                const SizedBox(height: 8),
                _buildStockList(),
                const SizedBox(height: 16),
                _buildActionButtons(),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}