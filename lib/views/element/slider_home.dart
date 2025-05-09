import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/utils/colorApp.dart';


class SliderHome extends StatefulWidget {
  @override
  _SliderHomeState createState() => _SliderHomeState();
}

class _SliderHomeState extends State<SliderHome> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> slides = [
    SlideOne(),
    SlideTwo(),
    SlideThree()
  ];

  void _nextSlide() {
    if (_currentPage < slides.length - 1) {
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
    return
      Stack(
        clipBehavior: Clip.none,
        children: [
          SizedBox(
            height: 182,
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: slides,
            ),
          ),
          if (_currentPage > 0)
            Positioned(
              top: 64,
              left: -8,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  backgroundColor: Colors.white,
                  minimumSize: Size(28, 28),
                  padding: EdgeInsets.zero,
                ),
                onPressed: _previousSlide,
                child: SvgPicture.asset(
                  'assets/icons/prev_owl.svg',
                )
              )
            ),
          if (_currentPage < slides.length - 1)
            Positioned(
              top: 64,
              right: -8,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  backgroundColor: Colors.white,
                  minimumSize: Size(28, 28),
                  padding: EdgeInsets.zero,
                ),
                onPressed: _nextSlide,
                child: SvgPicture.asset(
                  'assets/icons/next_owl.svg',
                )
              )
            ),
        ],
      );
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


//Slider 2
class Stock {
  final String title;
  final double percent;
  final bool status;

  Stock(this.title, this.percent, this.status);
}

class SlideTwo extends StatelessWidget {
  final List<Stock> stocks = [
    Stock('HPG', -0.38, false),
    Stock('FPT', -0.70, false),
    Stock('KSV', -8.15, false),
    Stock('VND', -0.37, false),
    Stock('MWG', 2.47, true),
    Stock('CEO', 2.47, true),
    Stock('VIX', 0.44, true),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
      ),
      child: Row(
        children:[
          Expanded(
              flex: 57,
              child: Column(
                children: [
                  Row(
                    children: [
                      stocks.length > 0 ? _SliderItemTwo(
                          title: stocks[0].title,
                          percent: stocks[0].percent,
                          flex: 6216,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                          ),
                          status: stocks[0].status
                      ) : SizedBox(),
                      const SizedBox(width: 2),
                      stocks.length > 1 ? _SliderItemTwo(
                          title: stocks[1].title,
                          percent: stocks[1].percent,
                          flex: 3784,
                          status: stocks[1].status
                      ) : SizedBox(),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      stocks.length > 3 ? _SliderItemTwo(
                        title: stocks[3].title,
                        percent: stocks[3].percent,
                        flex: 1,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                        ),
                        status: stocks[3].status
                      ) : SizedBox(),
                      SizedBox(width: 2),
                      stocks.length > 4 ? _SliderItemTwo(
                        title: stocks[4].title,
                        percent: stocks[4].percent,
                        flex: 1,
                        status: stocks[4].status
                      ) : SizedBox(),
                    ],
                  )
                ],
              )
          ),
          const SizedBox(width: 2),
          Expanded(
              flex: 43,
              child: Column(
                children: [
                  Row(
                    children: [
                      stocks.length > 2 ? _SliderItemTwo(
                        title: stocks[2].title,
                        percent: stocks[2].percent,
                        flex: 1,
                        row: true,
                        vertical: 20,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                        ),
                        status: stocks[2].status
                      ): SizedBox(),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      stocks.length > 5 ? _SliderItemTwo(
                        title: stocks[5].title,
                        percent: stocks[5].percent,
                        flex: 1,
                        status: stocks[5].status,
                        vertical: 20,
                      ) : SizedBox(),
                      const SizedBox(width: 2),
                      stocks.length > 6 ? _SliderItemTwo(
                        title: stocks[6].title,
                        percent: stocks[6].percent,
                        flex: 1,
                        status: stocks[6].status,
                        vertical: 20,
                        borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(12),
                        )
                      ) : SizedBox(),
                    ],
                  )
                ],
              )
          )
        ]
      )
    );
  }
}

Widget _SliderItemTwo({
  required title,
  required percent,
  double vertical = 13,
  bool status = false,
  BorderRadius borderRadius = BorderRadius.zero,
  required flex,
  bool row = false
}) {
  return Expanded(
      flex: flex,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: vertical,horizontal: 8),
        decoration: BoxDecoration(
          color: status ? ColorApp.colorGreen : ColorApp.colorRed,
          borderRadius: borderRadius,
        ),
        child:
          row ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.28,
                    color: Colors.white
                ),
              ),
              const SizedBox(width: 16),
              Text('$percent%',
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.28,
                    color: Colors.white
                ),
              )
            ],
          )
              :
          Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.28,
                  color: Colors.white
              ),
            ),
            const SizedBox(height: 8),
            Text('$percent%',
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.28,
                  color: Colors.white
              ),
            )
          ],
        ),
      )
  );
}


//Slider 3
class SlideThree extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dated = "${now.month}/${now.day}/${now.year}";

    return Container(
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
              const Text('Tỷ trọng:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                  letterSpacing: 0.1
                ),
              ),
              Text('Hôm nay ($dated)',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ColorApp.textGrey3
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 15.5, horizontal: 12),
              decoration: BoxDecoration(
                color: ColorApp.backgroundGreen2,
                borderRadius: BorderRadius.circular(8)
              ),
              child: Text(
                '61% Cổ phiếu',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 1.5
                ),
              ),
            )
          ),
          SizedBox(height: 8),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 15.5, horizontal: 12),
              decoration: BoxDecoration(
                  color: ColorApp.backgroundYellow,
                  borderRadius: BorderRadius.circular(8)
              ),
              child: Text(
                '39% Cổ phiếu',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.5
                ),
              ),
            )
          )
        ],
      ),
    );
  }
}

