import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:pinput/pinput.dart';
import 'package:get/get.dart';

import '../../../utils/colorApp.dart';
import '../../app/routes.dart';
import '../../controllers/home_controllers/home_controller.dart';
import '../../controllers/ranking_controllers/search_controller.dart';


class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  _SearchViewState createState() => _SearchViewState();
}


class _SearchViewState extends State<SearchView> {
  final SearchPortfolioController searchController = Get.put(SearchPortfolioController());
  final HomeController homeController = Get.find<HomeController>();


  @override
  Widget build(BuildContext context) {
    return
      SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            scrolledUnderElevation: 0,
            centerTitle: true,
            backgroundColor: Colors.transparent,
            flexibleSpace: Container(
              padding: EdgeInsets.fromLTRB(0, 5, 16, 0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      Get.back();
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/back.svg',
                    )
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromRGBO(0, 60, 255, 0.08),
                                offset: Offset(0, 4),
                                blurRadius: 20,
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: TextField(
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.43,
                                letterSpacing: -0.2
                            ),
                            onSubmitted: (String value) {
                              searchController.handleSearchPortfolio(value);
                              Get.back();
                              homeController.goToTab(1);
                              searchController.checkSearch.value = true;
                            },
                            decoration: InputDecoration(
                              hintText: 'Tìm kiếm danh mục',
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.only(left: 40),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(50),
                                borderSide: BorderSide.none,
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
                  )
                ],
              ),
            ),
          ),
          body: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  const Text('Tìm kiếm phổ biến',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                  SizedBox(height: 16),
                  SearchItem(),
                  SizedBox(height: 16),
                  SearchItem(),
                  SizedBox(height: 16),
                  SearchItem(),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        )
      );
  }
}

Widget SearchItem() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Container(
              width: 23,
              child: Text('1',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.43,
                ),
              )
          ),
          Text('12.4560 danh mục',
            style: TextStyle(
                fontSize: 14,
                height: 1.43,
                fontWeight: FontWeight.w500
            ),
          ),
          SizedBox(width: 4),
          SvgPicture.asset(
            'assets/icons/thunder.svg',
          )
        ],
      ),
      Text('157,6k',
        style: TextStyle(
            fontSize: 13,
            height: 1.54,
            color: ColorApp.textGrey2
        ),
      )
    ],
  );
}