import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/ranking_controllers/search_controller.dart';
import 'package:gfin/views/element/category_ranking.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../utils/colorApp.dart';

class RankingViews extends StatelessWidget {
  final SearchPortfolioController searchController = Get.put(SearchPortfolioController());


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return SafeArea(
      top: true,
      bottom: false,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Container(
            padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(searchController.checkSearch.value ? 'DANH SÁCH DANH MỤC' : 'BẢNG XẾP HẠNG DANH MỤC',
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        height: 1.6
                    ),
                  )
                ),
                SizedBox(height: 20),
                Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.search);
                      },
                      child: SizedBox(
                        height: 40,
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 40),
                          child: const Text(
                            'Tìm kiếm danh mục',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 1.43,
                              color: ColorApp.textGrey3,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 12,
                      child: SvgPicture.asset(
                        'assets/icons/search.svg',
                      )
                    )
                  ],
                ),
                SizedBox(height: 20),
                CategoryRanking(),
              ],
            ),
          ),
        ),
      )
    );
  }

}
