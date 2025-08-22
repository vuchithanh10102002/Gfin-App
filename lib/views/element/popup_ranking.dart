import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/ranking_controllers/send_rate_controller.dart';
import 'package:get/get.dart';
import '../../utils/colorApp.dart';
import '../widgets/button_primary.dart';

class PopupRanking extends StatefulWidget {
  final int id;

  const PopupRanking({
    Key? key, required this.id,
  });

  @override
  State<PopupRanking> createState() => _PopupRankingState();
}

class _PopupRankingState extends State<PopupRanking> {
  final SendRateController sendRateController = Get.find<SendRateController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    print(sendRateController.rateRes.value.data);
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width - 15,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => Text(
                        'Đánh giá (${sendRateController.rateRes.value.data?['total_rates'] ?? 0})',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            height: 1.55
                        ),
                      )
                    ),
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: SvgPicture.asset(
                            'assets/icons/icon-x.svg',
                          )
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(
                          () => Text(
                            sendRateController.rateRes.value.data?['avg_star'].toString() ?? '',
                            style: const TextStyle(
                              fontSize: 28,
                              height: 1.46,
                              fontWeight: FontWeight.w700,
                            ),
                          )
                      ),
                      Obx(
                          () => Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(5, (index) {
                              double starValue = index + 1;
                              double star = (sendRateController.rateRes.value.data?['avg_star'] ?? 0).toDouble();
                              if (star >= starValue) {
                                // Sao đầy
                                return Row(
                                  children: [
                                    SvgPicture.asset('assets/icons/star-2.svg'),
                                    const SizedBox(width: 2),
                                  ],
                                );
                              } else if (star >= starValue - 0.5) {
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
                          )
                      )
                    ],
                  ),
                  const SizedBox(width: 32),
                  Expanded(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    double percent = (sendRateController.rateRes.value.data?['star_5_percent'] ?? 0) / 100;

                                    return Stack(
                                      clipBehavior: Clip.hardEdge,
                                      children: [
                                        Container(
                                          height: 4,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(30),
                                            color: const Color(0xFFDEE2E6),
                                          ),
                                        ),
                                        Positioned(
                                          top: 0,
                                          left: 0,
                                          child: Container(
                                            height: 4,
                                            width: constraints.maxWidth * percent, // % của chiều rộng
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(30),
                                              color: ColorApp.main,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                )
                              ),
                              SizedBox(width: 8),
                              SizedBox(
                                width: 110,
                                child: Row(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 4),
                                    Obx(
                                        () => Text(
                                          '${sendRateController.rateRes.value.data?['star_5_percent'] ?? 0}%',
                                          style: const TextStyle(
                                              fontSize: 10,
                                              height: 1.4,
                                              color: Color(0xFF495057)
                                          ),
                                        )
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      double percent = (sendRateController.rateRes.value.data?['star_4_percent'] ?? 0) / 100;
                                      return Stack(
                                        clipBehavior: Clip.hardEdge,
                                        children: [
                                          Container(
                                            height: 4,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(30),
                                              color: const Color(0xFFDEE2E6),
                                            ),
                                          ),
                                          Positioned(
                                            top: 0,
                                            left: 0,
                                            child: Container(
                                              height: 4,
                                              width: constraints.maxWidth * percent,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(30),
                                                color: ColorApp.main,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  )
                              ),
                              SizedBox(width: 8),
                              SizedBox(
                                width: 110,
                                child: Row(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 4),
                                    Obx(
                                        () => Text(
                                          '${sendRateController.rateRes.value.data?['star_4_percent'] ?? 0}%',
                                          style: const TextStyle(
                                              fontSize: 10,
                                              height: 1.4,
                                              color: Color(0xFF495057)
                                          ),
                                        )
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      double percent = (sendRateController.rateRes.value.data?['star_3_percent'] ?? 0) / 100;
                                      return Stack(
                                        clipBehavior: Clip.hardEdge,
                                        children: [
                                          Container(
                                            height: 4,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(30),
                                              color: const Color(0xFFDEE2E6),
                                            ),
                                          ),
                                          Positioned(
                                            top: 0,
                                            left: 0,
                                            child: Container(
                                              height: 4,
                                              width: constraints.maxWidth * percent,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(30),
                                                color: ColorApp.main,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  )
                              ),
                              SizedBox(width: 8),
                              SizedBox(
                                width: 110,
                                child: Row(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 4),
                                    Obx(
                                        () => Text(
                                          '${sendRateController.rateRes.value.data?['star_3_percent'] ?? 0}%',
                                          style: const TextStyle(
                                              fontSize: 10,
                                              height: 1.4,
                                              color: Color(0xFF495057)
                                          ),
                                        )
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      double percent = (sendRateController.rateRes.value.data?['star_2_percent'] ?? 0) / 100;
                                      return Stack(
                                        clipBehavior: Clip.hardEdge,
                                        children: [
                                          Container(
                                            height: 4,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(30),
                                              color: const Color(0xFFDEE2E6),
                                            ),
                                          ),
                                          Positioned(
                                            top: 0,
                                            left: 0,
                                            child: Container(
                                              height: 4,
                                              width: constraints.maxWidth * percent,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(30),
                                                color: ColorApp.main,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  )
                              ),
                              SizedBox(width: 8),
                              SizedBox(
                                width: 110,
                                child: Row(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/star-2.svg',
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 4),
                                    Obx(
                                        () => Text(
                                          '${sendRateController.rateRes.value.data?['star_2_percent'] ?? 0}%',
                                          style: const TextStyle(
                                              fontSize: 10,
                                              height: 1.4,
                                              color: Color(0xFF495057)
                                          ),
                                        )
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      double percent = (sendRateController.rateRes.value.data?['star_1_percent'] ?? 0) / 100;
                                      return Stack(
                                        clipBehavior: Clip.hardEdge,
                                        children: [
                                          Container(
                                            height: 4,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(30),
                                              color: const Color(0xFFDEE2E6),
                                            ),
                                          ),
                                          Positioned(
                                            top: 0,
                                            left: 0,
                                            child: Container(
                                              height: 4,
                                              width: constraints.maxWidth * percent, // % của chiều rộng
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(30),
                                                color: ColorApp.main,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  )
                              ),
                              SizedBox(width: 8),
                              SizedBox(
                                width: 110,
                                child: Row(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                        SizedBox(width: 2),
                                        SvgPicture.asset(
                                          'assets/icons/star-un.svg',
                                          width: 13,
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 4),
                                    Obx(
                                        () => Text(
                                          '${sendRateController.rateRes.value.data?['star_1_percent'] ?? 0}%',
                                          style: const TextStyle(
                                              fontSize: 10,
                                              height: 1.4,
                                              color: Color(0xFF495057)
                                          ),
                                        )
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      )
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: ColorApp.backgroundGrey10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 22.5),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          int starCount = 5;
                          double spacing = 0;
                          double availableWidth =
                              constraints.maxWidth - (spacing * (starCount - 1));
                          double iconWidth = availableWidth / starCount;

                          return Obx(
                              () => Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(starCount, (index) {
                                  String asset = index < sendRateController.rate.value
                                      ? 'assets/icons/star-2.svg'
                                      : 'assets/icons/star-un.svg';
                                  return Padding(
                                    padding: EdgeInsets.only(
                                        right: index < starCount - 1 ? spacing : 0),
                                    child: GestureDetector(
                                      onTap: () {
                                        sendRateController.rate.value = index + 1;
                                      },
                                      child: SvgPicture.asset(
                                        asset,
                                        width: iconWidth,
                                      ),
                                    ),
                                  );
                                }),
                              )
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Đánh giá của bạn',
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.25,
                        fontWeight: FontWeight.w600
                      ),
                    ),
                    SizedBox(height: 4),
                    const Text(
                      'Để lại đánh giá của bạn về danh mục này',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.67,
                        color: Color(0xFF4E4D4F)
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: Opacity(
                        opacity: 0.5,
                        child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: ColorApp.main,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              minimumSize: Size.zero,
                              padding: EdgeInsets.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: () {
                              sendRateController.handleSendRateDetail(widget.id);
                              Navigator.of(context).pop();
                            },
                            child: const Text(
                              'Đánh giá',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600
                              ),
                            )
                        ),
                      ),
                      )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: ColorApp.main,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(
                        color: Color(0xFFD7DFE9),
                        width: 1.5,
                      ),
                    ),
                    minimumSize: Size.zero,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Đóng',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF455468),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}