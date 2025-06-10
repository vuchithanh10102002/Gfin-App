import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/views/element/history_item.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

import '../../../utils/colorApp.dart';
import '../element/chart_history.dart';


class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  _HistoryViewState createState() => _HistoryViewState();
}

class _ChartData {
  final int x;
  final double y;
  final bool showMarker;
  _ChartData(this.x, this.y, {this.showMarker = false});
}

class _HistoryViewState extends State<HistoryView> {
  String selected = '90 ngày';
  final List<String> items = ['7 ngày', '30 ngày', '90 ngày'];


  @override
  Widget build(BuildContext context) {
    List<_ChartData> _getChartData() {
      return <_ChartData>[
        _ChartData(0, 20),
        _ChartData(1, 25),
        _ChartData(2, 22),
        _ChartData(3, 30, showMarker: true),
        _ChartData(4, 50),
        _ChartData(5, 65),
        _ChartData(6, 62),
        _ChartData(7, 48),
        _ChartData(8, 42),
        _ChartData(9, 55),
        _ChartData(10, 52),
        _ChartData(11, 50, showMarker: true),
      ];
    }


    return
      SafeArea(
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              scrolledUnderElevation: 0,
              centerTitle: true,
              backgroundColor: Colors.transparent,
              title: const Text(
                'Lịch sử lãi/lỗ',
                style: TextStyle(
                  color: ColorApp.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              leading: Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    Get.back();
                    // if (offRoute == null) {
                    //   Get.back();
                    // } else {
                    //   Get.toNamed(offRoute);
                    // }
                  },
                  icon: SvgPicture.asset('assets/icons/back.svg'),
                ),
              ),
            ),
            body: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child:
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      border: Border(
                          top: BorderSide(width: 4, color: Color.fromRGBO(118, 118, 128, 0.12)),
                          bottom: BorderSide(width: 4, color: Color.fromRGBO(118, 118, 128, 0.12))
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 16),
                        const Text(
                          'Danh mục Market Volatility Patterns',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600
                          ),
                        ),
                        SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('+50%',
                              style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.48,
                                  height: 1,
                                  color: ColorApp.colorGreen
                              ),
                            ),
                            SizedBox(
                              height: 23,
                              child: DropdownButton<String>(
                                value: selected,
                                style: TextStyle(fontSize: 14,color: ColorApp.textPrimary, fontWeight: FontWeight.w600, height: 1, letterSpacing: -0.28),
                                icon: Container(
                                  margin: EdgeInsets.only(left: 6),
                                  child: SvgPicture.asset('assets/icons/arrow-down-3.svg'),
                                ),
                                underline: SizedBox(),
                                onChanged: (String? value) {
                                  if (value != null) setState(() => selected = value);
                                },
                                items: items.map((String value) {
                                  return DropdownMenuItem(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 204,
                          child: SfCartesianChart(
                            plotAreaBorderWidth: 0,
                            primaryXAxis: const NumericAxis(
                              isVisible: false,
                            ),
                            primaryYAxis: const NumericAxis(
                              minimum: 0,
                              maximum: 70,
                              interval: 10,
                              axisLine: AxisLine(width: 0),
                              majorGridLines: MajorGridLines(
                                dashArray: <double>[5, 5],
                              ),
                              labelFormat: '{value}%',
                              labelStyle: TextStyle(
                                color: ColorApp.textGrey2,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                height: 1,
                              ),
                            ),
                            series: <CartesianSeries<dynamic, dynamic>>[
                              // Vùng biểu đồ
                              SplineAreaSeries<_ChartData, int>(
                                dataSource: _getChartData(),
                                xValueMapper: (_ChartData data, _) => data.x,
                                yValueMapper: (_ChartData data, _) => data.y,
                                borderColor: ColorApp.colorGreen,
                                borderWidth: 0.95,
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    const Color(0xFF24B54D).withOpacity(0.3),
                                    const Color.fromRGBO(143, 236, 208, 0.0001),
                                  ],
                                  stops: [0.0, 0.9957],
                                ),
                                markerSettings: const MarkerSettings(isVisible: false), // Không hiển thị marker ở đây
                              ),

                              ScatterSeries<_ChartData, int>(
                                dataSource: _getChartData().where((data) => data.showMarker).toList(),
                                xValueMapper: (data, _) => data.x,
                                yValueMapper: (data, _) => data.y,
                                markerSettings: const MarkerSettings(
                                  isVisible: true,
                                  width: 4,
                                  height: 4,
                                  shape: DataMarkerType.circle,
                                  color: Colors.white,
                                  borderColor: ColorApp.colorGreen,
                                  borderWidth: 1,
                                ),
                              ),
                            ],
                            annotations: <CartesianChartAnnotation>[
                              for (var data in _getChartData())
                                if (data.showMarker)
                                  CartesianChartAnnotation(
                                    widget: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Color.fromRGBO(22, 173, 105, 0.1),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        '+${data.y}%',
                                        style: const TextStyle(
                                          color: ColorApp.colorGreen,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                    coordinateUnit: CoordinateUnit.point,
                                    x: data.x > 7 ? data.x - 0.8 : data.x,
                                    y: data.y + 6,
                                  ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          const Text(
                            'Lịch sử mã cổ phiếu',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600
                              ),
                            ),
                            SizedBox(
                              height: 23,
                              child: DropdownButton<String>(
                                value: selected,
                                style: TextStyle(fontSize: 14,color: ColorApp.textPrimary, fontWeight: FontWeight.w600, height: 1, letterSpacing: -0.28),
                                icon: Container(
                                  margin: EdgeInsets.only(left: 6),
                                  child: SvgPicture.asset('assets/icons/arrow-down-3.svg'),
                                ),
                                underline: SizedBox(),
                                onChanged: (String? value) {
                                  if (value != null) setState(() => selected = value);
                                },
                                items: items.map((String value) {
                                  return DropdownMenuItem(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 24),
                        Container(
                          height: 14,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    alignment: Alignment.centerLeft,
                                    width: 60,
                                    child: GestureDetector(
                                      child: Row(
                                        children: [
                                          Text('Mã CP',
                                            style: TextStyle(
                                                fontSize: 12,
                                                height: 1.16,
                                                fontWeight: FontWeight.w500,
                                                color: ColorApp.textGrey2
                                            ),
                                          ),
                                          SizedBox(width: 4),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/fillter-top.svg',
                                                color: ColorApp.textGrey2,
                                              ),
                                              SizedBox(height: 2),
                                              SvgPicture.asset(
                                                'assets/icons/fillter-bottom.svg',
                                                color: ColorApp.main,
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  GestureDetector(
                                    child: Row(
                                      children: [
                                        Text('Sàn GD',
                                          style: TextStyle(
                                              fontSize: 12,
                                              height: 1.16,
                                              fontWeight: FontWeight.w500,
                                              color: ColorApp.textGrey2
                                          ),
                                        ),
                                        SizedBox(width: 4),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                              'assets/icons/fillter-top.svg',
                                              color: ColorApp.textGrey2,
                                            ),
                                            SizedBox(height: 2),
                                            SvgPicture.asset(
                                              'assets/icons/fillter-bottom.svg',
                                              color: ColorApp.main,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              GestureDetector(
                                child: Row(
                                  children: [
                                    const Text('%LL/TG nắm giữ',
                                      style: TextStyle(
                                          fontSize: 12,
                                          height: 1.16,
                                          fontWeight: FontWeight.w500,
                                          color: ColorApp.textGrey2
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/fillter-top.svg',
                                          color: ColorApp.textGrey2,
                                        ),
                                        SizedBox(height: 2),
                                        SvgPicture.asset(
                                          'assets/icons/fillter-bottom.svg',
                                          color: ColorApp.main,
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 320,
                          child: ListView.builder(
                            itemCount: 20,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.only(bottom: 16),
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: HistoryItem(),
                              );
                            },
                          )
                        ),
                      ],
                    ),
                  )
                ],
              )
            ),
          )
      );
  }
}

