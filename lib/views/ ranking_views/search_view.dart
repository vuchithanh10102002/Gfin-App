import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/app_controllers/app_data_controller.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:pinput/pinput.dart';
import 'package:get/get.dart';

import '../../../utils/colorApp.dart';
import '../../app/routes.dart';
import '../../controllers/home_controllers/home_controller.dart';
import '../../controllers/ranking_controllers/search_controller.dart';
import '../../services/response/api_status.dart';


class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  _SearchViewState createState() => _SearchViewState();
}


class _SearchViewState extends State<SearchView> {
  final SearchPortfolioController searchController = Get.put(SearchPortfolioController());
  final HomeController homeController = Get.find<HomeController>();
  final AppDataController appDataController = Get.find<AppDataController>();

  @override
  Widget build(BuildContext context) {
    print(appDataController.appDataRes.value.data?.trending);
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
                  SizedBox(height: 8),
                  Obx(
                      () {
                        if(appDataController.appDataRes.value.status == Status.loading) {
                          return const SizedBox(
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(color: ColorApp.main),
                            ),
                          );
                        }

                        return ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: appDataController.appDataRes.value.data!.trending!.length,
                          separatorBuilder: (context, index) => SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final dynamic item = appDataController.appDataRes.value.data!.trending?[index];

                            return GestureDetector(
                              onTap: () {
                                searchController.handleSearchPortfolio('', trending: item['id']);
                                Get.back();
                                homeController.goToTab(1);
                                searchController.checkSearch.value = true;
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Row(
                                        children: [
                                          SizedBox(
                                              width: 23,
                                              child: Text(
                                                '${index + 1}',
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  height: 1.43,
                                                ),
                                              )
                                          ),
                                          Flexible(
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Flexible(
                                                  child: Text(
                                                    item['title'],
                                                    style: const TextStyle(
                                                        fontSize: 14,
                                                        height: 1.43,
                                                        fontWeight: FontWeight.w500
                                                    ),
                                                    maxLines: null,
                                                  )
                                                ),
                                                SizedBox(width: 4),
                                                SvgPicture.asset(
                                                  'assets/icons/thunder.svg',
                                                ),
                                                SizedBox(width: 4),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Text(
                                      item['interested'].toString(),
                                      style: const TextStyle(
                                          fontSize: 13,
                                          height: 1.54,
                                          color: ColorApp.textGrey2
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                  )
                ],
              ),
            ),
          ),
        )
      );
  }
}
