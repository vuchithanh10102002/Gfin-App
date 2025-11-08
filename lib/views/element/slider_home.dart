import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/slider_controller.dart';
import 'package:gfin/services/response/api_status.dart';
import 'package:gfin/utils/colorApp.dart';
import 'package:get/get.dart';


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
  final SliderController sliderController = Get.put(SliderController());

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Obx(
          () {

            if (sliderController.sliders.value.status == Status.loading) {
              return Container(
                padding: EdgeInsets.all(16),
                alignment: Alignment.center,
                child: const CircularProgressIndicator(
                  color: ColorApp.main,
                ),
              );
            }

            final List<dynamic> slide1Data = sliderController.sliders.value.data?['slide_1'] ?? [];
            return Row(
              children: slide1Data.asMap().entries.expand((entry) {
                int index = entry.key;
                Map<String, dynamic> item = entry.value;

                return [
                  if (index > 0) SizedBox(width: 8),
                  _sliderOneItem(
                    title: item['exchange'],
                    number: item['current_close'],
                    percent: item['percent_change'].abs().toString(),
                    status: item['percent_change'] > 0 ? true : false,
                  ),
                ];
              },
            ).toList());
          }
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
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                      Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(number,
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    height: 1.43,
                                    letterSpacing: 0.1,
                                    color: status ? ColorApp.colorGreen : ColorApp.colorRed
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
                width: double.infinity,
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
  final SliderController sliderController = Get.put(SliderController());
  // final List<Stock> stocks = [
  //   Stock('HPG', -0.38, false),
  //   Stock('FPT', -0.70, false),
  //   Stock('KSV', -8.15, false),
  //   Stock('VND', -0.37, false),
  //   Stock('MWG', 2.47, true),
  //   Stock('CEO', 2.47, true),
  //   Stock('VIX', 0.44, true),
  // ];



  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
      ),
      child: Obx(
        () {
          final List<dynamic> stocks = sliderController.sliders.value.data?['slide_2'] ?? [];

          if(sliderController.sliders.value.status == Status.loading) {
            return Container(
              padding: EdgeInsets.all(16),
              alignment: Alignment.center,
              child: const CircularProgressIndicator(
                color: ColorApp.main,
              ),
            );
          }

          return Row(
              children:[
                Expanded(
                    flex: 57,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            stocks.length > 0 ? _SliderItemTwo(
                                title: stocks[0]['symbol'],
                                percent: stocks[0]['percent_change_txt'],
                                flex: 6216,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                ),
                                status: stocks[0]['percent_change'] > 0 ? true : false
                            ) : SizedBox(),
                            const SizedBox(width: 2),
                            stocks.length > 1 ? _SliderItemTwo(
                                title: stocks[1]['symbol'],
                                percent: stocks[1]['percent_change_txt'],
                                flex: 3784,
                                status: stocks[1]['percent_change'] > 0 ? true : false
                            ) : SizedBox(),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            stocks.length > 3 ? _SliderItemTwo(
                                title: stocks[3]['symbol'],
                                percent: stocks[3]['percent_change_txt'],
                                flex: 1,
                                borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(12),
                                ),
                                status: stocks[3]['percent_change'] > 0 ? true : false
                            ) : SizedBox(),
                            SizedBox(width: 2),
                            stocks.length > 4 ? _SliderItemTwo(
                                title: stocks[4]['symbol'],
                                percent: stocks[4]['percent_change_txt'],
                                flex: 1,
                                status: stocks[4]['percent_change'] > 0 ? true : false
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
                                title: stocks[2]['symbol'],
                                percent: stocks[2]['percent_change_txt'],
                                flex: 1,
                                row: true,
                                vertical: 20,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(12),
                                ),
                                status: stocks[2]['percent_change'] > 0 ? true : false
                            ): SizedBox(),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            stocks.length > 5 ? _SliderItemTwo(
                              title: stocks[5]['symbol'],
                              percent: stocks[5]['percent_change_txt'],
                              flex: 1,
                              status: stocks[5]['percent_change'] > 0 ? true : false,
                              vertical: 20,
                            ) : SizedBox(),
                            const SizedBox(width: 2),
                            stocks.length > 6 ? _SliderItemTwo(
                                title: stocks[6]['symbol'],
                                percent: stocks[6]['percent_change_txt'],
                                flex: 1,
                                status: stocks[6]['percent_change'] > 0 ? true : false,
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
          );
        }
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
              Text('$percent',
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
            Text('$percent',
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.28,
                  color: Colors.white
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          ],
        ),
      )
  );
}


//Slider 3
class SlideThree extends StatelessWidget {
  final SliderController sliderController = Get.put(SliderController());

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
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
              Text('Hôm nay (${sliderController.sliders.value.data?['slide_3']['current_date']})',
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
                '${sliderController.sliders.value.data?['slide_3']['percent_money']}',
                style: const TextStyle(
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
                '${sliderController.sliders.value.data?['slide_3']['percent_stock']}',
                style: const TextStyle(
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

