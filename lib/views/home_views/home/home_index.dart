import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/home_controllers/home_controller.dart';
import 'package:gfin/views/element/notifyGlobal.dart';
import 'package:gfin/views/element/slider_home.dart';
import 'package:gfin/views/element/user_list.dart';
import 'package:gfin/views/home_views/home/home_screen.dart';
import 'package:marquee/marquee.dart';

import '../../../app/routes.dart';
import '../../../controllers/home_controllers/category_controllers/category_follow_controller.dart';
import '../../../controllers/home_controllers/category_controllers/category_list_controller.dart';
import '../../../utils/colorApp.dart';
import '../../element/category_follow.dart';
import '../../element/category_list.dart';


class HomeIndex extends StatelessWidget {
  HomeIndex({super.key});

  final HomeController homeController = Get.put(HomeController());
  final CategoryFollowController categoryFollowController = Get.put(CategoryFollowController());
  final CategoryListController categoryListController = Get.put(CategoryListController());


  @override
  Widget build(BuildContext context) {
    return Container(
      child:Column(
        children: [
          Stack(
            children: [
              SizedBox(
                height: 40,
                child: TextField(
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.43,
                      letterSpacing: -0.2
                  ),
                  onTap: () {
                    Get.toNamed(Routes.search);
                  },
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: 'Tìm kiếm',
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.only(left: 40),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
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
          const SizedBox(height: 20),
          SliderHome(),
          const SizedBox(height: 20),
          //Thanh thông báo chạy chữ
          Obx(() {
            final notifications = homeController.globalNotifyList.value.data ?? [];
            return NotifyGlobal(notifications: notifications);
          }),
          const SizedBox(height: 20),
          //Danh mục theo dõi
          CategoryFollow(),
          const SizedBox(height: 20),
          Container(
            // height: 88,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: ColorApp.main,
            ),
            width: double.infinity,
            child: Image.asset('assets/images/banner.jpg', fit: BoxFit.cover,),
          ),
          const SizedBox(height: 20),
          //Danh sách danh mục
          CategoryList(),
          const SizedBox(height: 20),
          //Xếp hạng chuyên gia
          UserList(),
          const SizedBox(height: 120),
          // Container(
          //   // height: 88,
          //   clipBehavior: Clip.hardEdge,
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(12),
          //     color: ColorApp.main,
          //   ),
          //   width: double.infinity,
          //   child: Image.asset('assets/images/banner.jpg', fit: BoxFit.cover,),
          // ),

        ],
      ),
    );
  }
}



