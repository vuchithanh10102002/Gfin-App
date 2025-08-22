import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/history_controllers/history_controller.dart';
import 'package:gfin/views/element/history_item.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../utils/colorApp.dart';
import '../../services/response/api_status.dart';
import '../widgets/datepicker.dart';


class HistoryView extends StatefulWidget {
  const HistoryView({super.key, this.portfolio, this.stock, this.checkFollow = false});

  final dynamic portfolio;
  final dynamic stock;
  final bool checkFollow;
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
  final HistoryController historyController = Get.put(HistoryController());
  DateTimeRange? selectedDateRange;


  @override
  Widget build(BuildContext context) {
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
              child: Column(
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
                        Text(
                          'Danh mục ${widget.portfolio.title}',
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600
                          ),
                        ),
                        SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(widget.portfolio.avg_profit_loss_txt,
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.48,
                                  height: 1,
                                  color: ColorApp.colorGreen
                              ),
                            ),
                            CalendarDateRangePickerWidget(
                              onDateRangeSelected: (startDate, endDate) {
                                if (startDate != null && endDate != null) {
                                  final startDateStr = DateFormat('d/M/yyyy').format(startDate);
                                  final endDateStr = DateFormat('d/M/yyyy').format(endDate);

                                  historyController.handleGetHistoryPortfolio(widget.portfolio.id, '$startDateStr - $endDateStr');
                                }
                              },
                            ),
                          ],
                        ),
                        Obx(
                            () {
                              if(historyController.chartRes.value.status == Status.loading) {
                                return const SizedBox(
                                  height: 200,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: ColorApp.main,
                                    ),
                                  ),
                                );
                              }

                              List<_ChartData> _getChartData() {
                                // Null check và type casting an toàn
                                final dynamic markerData = historyController.chartRes.value.data?['marker'];
                                final dynamic valueData = historyController.chartRes.value.data?['data'];

                                // Convert với null check
                                List<int> marker = [];
                                List<double> data = [];

                                if (markerData != null) {
                                  if (markerData is List) {
                                    marker = markerData.map<int>((e) => e is int ? e : int.tryParse(e.toString()) ?? 0).toList();
                                  }
                                }

                                if (valueData != null) {
                                  if (valueData is List) {
                                    data = valueData.map<double>((e) => e is double ? e : double.tryParse(e.toString()) ?? 0.0).toList();
                                  }
                                }

                                // Nếu data rỗng, return empty list
                                if (data.isEmpty) {
                                  return [];
                                }

                                List<_ChartData> chartData = [];

                                for (int i = 0; i < data.length; i++) {
                                  bool showMarker = marker.contains(i);
                                  chartData.add(_ChartData(i, data[i], showMarker: showMarker));
                                }

                                return chartData;
                              }

                              return SizedBox(
                                height: 204,
                                child: SfCartesianChart(
                                  margin: const EdgeInsets.all(5),
                                  plotAreaBorderWidth: 0,
                                  primaryXAxis: const NumericAxis(
                                    isVisible: false,
                                  ),
                                  primaryYAxis: const NumericAxis(
                                    minimum: -20,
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
                                              '${data.y}%',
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
                              );
                            }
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
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          Text(
                            'Lịch sử mã cổ phiếu',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            CalendarDateRangePickerWidget(
                              onDateRangeSelected: (startDate, endDate) {
                                if (startDate != null && endDate != null) {
                                  final startDateStr = DateFormat('d/M/yyyy').format(startDate);
                                  final endDateStr = DateFormat('d/M/yyyy').format(endDate);

                                  historyController.startDateStr.value = startDateStr;
                                  historyController.endDateStr.value = endDateStr;

                                  historyController.handleGetStockHistory(widget.portfolio.id, '$startDateStr - $endDateStr');
                                }
                              },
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
                                  Obx(
                                      () => GestureDetector(
                                        onTap: () {
                                          historyController.checkLL.value = false;
                                          historyController.checkSan.value = false;

                                          if(historyController.checkMa.value) {
                                            if(historyController.sort.value == 'symbol-desc') {
                                              historyController.sort.value = 'symbol-asc';
                                            } else if(historyController.sort.value == 'symbol-asc') {
                                              historyController.sort.value = 'symbol-desc';
                                            }
                                          } else {
                                            historyController.sort.value = 'symbol-desc';
                                          }

                                          historyController.checkMa.value = true;
                                          historyController.changeSort(widget.portfolio.id);
                                        },
                                        child: Row(
                                          children: [
                                            Text(
                                              'Mã CP',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  height: 1.16,
                                                  fontWeight: FontWeight.w500,
                                                  color: historyController.checkMa.value ? ColorApp.main : ColorApp.textGrey2),
                                            ),
                                            SizedBox(width: 4),
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/icons/fillter-top.svg',
                                                  color: historyController.sort.value == 'symbol-asc' ? ColorApp.main : ColorApp.textGrey2,
                                                ),
                                                SizedBox(height: 2),
                                                SvgPicture.asset(
                                                  'assets/icons/fillter-bottom.svg',
                                                  color: historyController.sort.value == 'symbol-desc' ? ColorApp.main : ColorApp.textGrey2,
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      )
                                  ),
                                  const SizedBox(width: 12),
                                  Obx(
                                      () => GestureDetector(
                                        onTap: () {
                                          historyController.checkMa.value = false;
                                          historyController.checkLL.value = false;

                                          if(historyController.checkSan.value) {
                                            if(historyController.sort.value == 'exchange-desc') {
                                              historyController.sort.value = 'exchange-asc';
                                            } else if(historyController.sort.value == 'exchange-asc') {
                                              historyController.sort.value = 'exchange-desc';
                                            }
                                          } else {
                                            historyController.sort.value = 'exchange-desc';
                                          }

                                          historyController.checkSan.value = true;
                                          historyController.changeSort(widget.portfolio.id);
                                        },
                                        child: Row(
                                          children: [
                                            Text(
                                              'Sàn GD',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  height: 1.16,
                                                  fontWeight: FontWeight.w500,
                                                  color: historyController.checkSan.value ? ColorApp.main : ColorApp.textGrey2),
                                            ),
                                            SizedBox(width: 4),
                                            Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/icons/fillter-top.svg',
                                                  color: historyController.sort.value == 'exchange-asc' ? ColorApp.main : ColorApp.textGrey2,
                                                ),
                                                SizedBox(height: 2),
                                                SvgPicture.asset(
                                                  'assets/icons/fillter-bottom.svg',
                                                  color: historyController.sort.value == 'exchange-desc' ? ColorApp.main : ColorApp.textGrey2,
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      )
                                  ),
                                ],
                              ),
                              Obx(
                                  () => GestureDetector(
                                    onTap: () {
                                      historyController.checkMa.value = false;
                                      historyController.checkSan.value = false;

                                      if(historyController.checkLL.value) {
                                        if(historyController.sort.value == 'profit-desc') {
                                          historyController.sort.value = 'profit-asc';
                                        } else if(historyController.sort.value == 'profit-asc') {
                                          historyController.sort.value = 'profit-desc';
                                        }
                                      } else {
                                        historyController.sort.value = 'profit-desc';
                                      }

                                      historyController.checkLL.value = true;
                                      historyController.changeSort(widget.portfolio.id);
                                    },
                                    child: Row(
                                      children: [
                                        Text(
                                          '%LL/TG nắm giữ',
                                          style: TextStyle(
                                              fontSize: 12,
                                              height: 1.16,
                                              fontWeight: FontWeight.w500,
                                              color: historyController.checkLL.value ? ColorApp.main : ColorApp.textGrey2),
                                        ),
                                        SizedBox(width: 4),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                              'assets/icons/fillter-top.svg',
                                              color: historyController.sort.value == 'profit-asc' ? ColorApp.main : ColorApp.textGrey2,
                                            ),
                                            SizedBox(height: 2),
                                            SvgPicture.asset(
                                              'assets/icons/fillter-bottom.svg',
                                              color: historyController.sort.value == 'profit-desc' ? ColorApp.main : ColorApp.textGrey2,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  )
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Obx(
                                () {
                              if(historyController.stockChartRes.value.status == Status.loading) {
                                return const Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Center(
                                    child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                  ),
                                );
                              }

                              return ListView.builder(
                                shrinkWrap: true,
                                itemCount: historyController.stockChartRes.value.data?.length,
                                physics: const BouncingScrollPhysics(),
                                padding: const EdgeInsets.only(bottom: 16),
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: HistoryItem(item: historyController.stockChartRes.value.data?[index], checkFollow: widget.checkFollow),
                                  );
                                },
                              );
                            }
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

