import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/g_controllers/qlthunhap_controller.dart';
import 'package:gfin/utils/colorApp.dart';

class SliderMonth extends StatefulWidget {
  @override
  _SliderMonthState createState() => _SliderMonthState();
}

class _SliderMonthState extends State<SliderMonth> {
  final PageController _pageController = PageController();
  final QLThuNhapController _controller = Get.find<QLThuNhapController>();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(_onScroll);
    // Kiểm tra nếu chưa có data thì mới fetch
    if (_controller.monthlyIncomes.isEmpty) {
      _controller.fetchIncome(type: 'month');
    }
  }

  @override
  void dispose() {
    _pageController.removeListener(_onScroll);
    _pageController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Load more khi scroll gần cuối
    if (_controller.monthlyIncomes.length - _currentPage <= 2 &&
        _controller.hasMoreMonthData.value &&
        !_controller.isLoadingMore.value) {
      _controller.loadMoreMonths(type: 'month');
    }
  }

  void _nextSlide() {
    if (_currentPage < _controller.monthlyIncomes.length - 1) {
      _currentPage++;
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {});
    }
  }

  void _previousSlide() {
    if (_currentPage > 0) {
      _currentPage--;
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final incomes = _controller.monthlyIncomes;

      if (!_controller.monthDataLoaded.value && incomes.isEmpty) {
        return Center(child: CircularProgressIndicator());
      }

      if (incomes.isEmpty && _controller.monthDataLoaded.value) {
        return Center(child: Text('Không có dữ liệu'));
      }

      return Stack(
        clipBehavior: Clip.none,
        children: [
          SizedBox(
            height: 64,
            child: PageView.builder(
              controller: _pageController,
              itemCount: incomes.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                final data = incomes[index];
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'THÁNG ${data['month']}/${data['year']}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.45,
                          letterSpacing: -0.28,
                          color: ColorApp.colorGrey,
                        ),
                      ),
                      SizedBox(height: 4),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: data['income_txt'],
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w600,
                                height: 1.25,
                                color: ColorApp.colorBlue2,
                              ),
                            ),
                            const TextSpan(
                              text: 'đ',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w500,
                                height: 1.25,
                                color: ColorApp.colorBlue2,
                                decoration: TextDecoration.underline,
                                decorationColor: ColorApp.colorBlue2,
                                decorationThickness: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          if (_currentPage > 0)
            Positioned(
              top: 10,
              left: -8,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  minimumSize: Size(28, 28),
                  padding: EdgeInsets.zero,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                ),
                onPressed: _previousSlide,
                child: SvgPicture.asset('assets/icons/prev-icon.svg'),
              ),
            ),
          if (_currentPage < incomes.length - 1)
            Positioned(
              top: 10,
              right: -8,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  minimumSize: Size(28, 28),
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  padding: EdgeInsets.zero,
                ),
                onPressed: _nextSlide,
                child: SvgPicture.asset('assets/icons/next-icon.svg'),
              ),
            ),
          // Show loading indicator when loading more data
          if (_controller.isLoadingMore.value)
            const Positioned(
              right: -40,
              top: 20,
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
        ],
      );
    });
  }
}

//Slider 1
class SlideOne extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
      ),
      child: Row(
        children: [
          _sliderOneItem(
              title: 'VNIndex',
              number: '1,296.75',
              percent: '0.59',
              status: true
          ),
          SizedBox(width: 8),
          _sliderOneItem(
              title: 'HNXIndex',
              number: '237.75',
              percent: '0.19',
              status: false
          ),
          SizedBox(width: 8),
          _sliderOneItem(
              title: 'UPIndex',
              number: '100.61',
              percent: '0.53',
              status: true
          )
        ],
      ),
    );
  }
}

Widget _sliderOneItem({
  required title,
  required number,
  required percent,
  bool status = false,
}) {
  return Expanded(
      child: Container(
        height: 150,
        decoration: BoxDecoration(
            color: status ? ColorApp.backgroundGreen : ColorApp.backgroundRed,
            borderRadius: BorderRadius.circular(8)
        ),
        child:
        Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(12, 12, 12, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                        letterSpacing: 0.1
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        width: 2,
                        height: 40,
                        decoration: BoxDecoration(
                          color: status ? ColorApp.colorGreen : ColorApp.colorRed,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(1),
                            bottom: Radius.circular(1),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        children: [
                          Text(number,
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                height: 1.43,
                                letterSpacing: 0.1,
                                color: status ? ColorApp.colorGreen : ColorApp.colorRed
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            // height: 16,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: status ? ColorApp.colorGreen : ColorApp.colorRed
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  status ? 'assets/icons/up.svg' : 'assets/icons/down.svg',
                                ),
                                const SizedBox(width: 3),
                                Text('$percent%',
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.1,
                                      color: Colors.white
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      )
                    ]
                    ,
                  )
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 30,
              child: SvgPicture.asset(
                status ? 'assets/icons/chart_up.svg' : 'assets/icons/chart_down.svg',
                width: double.infinity, // 👈 Chiếm toàn bộ chiều rộng
                fit: BoxFit.cover,
              ),
            )
          ],
        ),
      )
  );
}