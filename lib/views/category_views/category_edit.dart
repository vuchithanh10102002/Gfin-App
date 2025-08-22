import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/controllers/ai_controllers/category_edit_controller.dart';
import 'package:gfin/controllers/app_controllers/app_data_controller.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:gfin/views/widgets/text_area_container.dart';
import 'package:gfin/views/widgets/text_input_container.dart';
import 'package:image_picker/image_picker.dart';

import '../../app/routes.dart';
import '../../controllers/ai_controllers/category_delete_controller.dart';
import '../../services/response/api_status.dart';
import '../../utils/colorApp.dart';
import '../element/category_follow_item.dart';
import '../element/popup_edit_category.dart';
import '../element/popup_error.dart';
import '../widgets/button_primary.dart';


class CategoryEdit extends StatefulWidget {
  const CategoryEdit({super.key});

  @override
  _CategoryEditState createState() => _CategoryEditState();
}

class _CategoryEditState extends State<CategoryEdit> {
  CategoryEditController categoryEditController = Get.find<CategoryEditController>();
  AppDataController appDataController = Get.find<AppDataController>();
  final CategoryDeleteController categoryDeleteController = Get.find<CategoryDeleteController>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _desController = TextEditingController();
  final TextEditingController _feeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  final arguments = Get.arguments;

  int _currentIndex = 0;
  int get itemCount => 8;

  List<Widget> items = List.generate(8, (index) => CategoryFollowItem(item: null,));

  void _showError(int stockId, int portFolioId) {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        image: 'assets/images/trash-bin-2.png',
        title: 'Xóa mã cố phiếu?',
        content: 'Bạn có chắc chắn muốn xóa mã này không?',
        event: () async => await categoryDeleteController.handlePortfolioDeleteFromUser(stockId, portFolioId),
      ),
    );
  }

  Future<void> _pickImageFromGallery() async {
    final returnedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;
    printInfo(info: returnedImage.path);
    categoryEditController.handleUploadImage(File(returnedImage.path));
  }

  @override
  Widget build(BuildContext context) {
    final data = appDataController.appDataRes.value.data;
    final userLevel = data?.userInfo?['level'] ?? 0;
    final limitFollowing = data?.configs.limitFollowingByVipLevel[userLevel];
    return ScreenContainer(
      padding: 0,
      title: 'Chỉnh sửa danh mục',
      widget: Column(
          children: [
            DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  TabBar(
                    onTap: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    padding: EdgeInsets.zero,
                    labelPadding: EdgeInsets.symmetric(horizontal: 16),
                    isScrollable: true,
                    indicatorColor: ColorApp.main,
                    labelColor: ColorApp.main,
                    dividerColor: ColorApp.colorPurple,
                    unselectedLabelColor: ColorApp.textGrey3,
                    indicatorSize: TabBarIndicatorSize.tab,
                    tabAlignment: TabAlignment.start,
                    tabs: const [
                      Tab(
                        child: Text('Danh sách cổ phiếu',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                      ),
                      Tab(
                        child: Text('Thông tin',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Visibility(
                    visible: _currentIndex == 0 ? true : false,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      color: Colors.white,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Danh sách mã cổ phiếu',
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            height: 1.5
                                        ),
                                      ),
                                    ],
                                  )
                              ),
                              Visibility(
                                  visible: true,
                                  child: SizedBox(
                                    height: 32,
                                    child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          elevation: 0,
                                          shadowColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          backgroundColor: ColorApp.backgroundPurple,
                                          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                        ),
                                        onPressed: () {
                                          Get.toNamed(Routes.categoryCreate, arguments: {
                                            'stockEdit': true,
                                            'portFolioId': arguments['portFolioId'],
                                            'stockIds': arguments['stockIds'],
                                            'stockList': arguments['stockList'],
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            SvgPicture.asset('assets/icons/plus-3.svg'),
                                            SizedBox(width: 6),
                                            const Text('Thêm mã',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: -0.28,
                                                  height: 1,
                                                  color: ColorApp.main
                                              ),
                                            )
                                          ],
                                        )
                                    ),
                                  )
                              )
                            ],
                          ),
                          SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                      width: 60,
                                      child: const Text(
                                        'Mã CP',
                                        style: TextStyle(
                                            fontSize: 12,
                                            height: 1
                                        ),
                                      )
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'Giá hiện tại',
                                    style: TextStyle(
                                        fontSize: 12,
                                        height: 1
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                ],
                              ),
                              RichText(
                                textAlign: TextAlign.right,
                                text: const TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '%Tăng',
                                      style: TextStyle(
                                        color: ColorApp.textGreen,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                      ),
                                    ),
                                    TextSpan(
                                      text: '/',
                                      style: TextStyle(
                                        color: ColorApp.textGrey2,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'Giảm',
                                      style: TextStyle(
                                        color: ColorApp.colorRed,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        height: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 8),
                          Obx(
                              () {
                                if(categoryEditController.portFolioRes.value.status == Status.loading) {
                                  return const SizedBox(
                                    height: 200,
                                    child: Center(
                                      child: CircularProgressIndicator(color: ColorApp.main),
                                    ),
                                  );
                                }

                                if(categoryEditController.portFolioRes.value.status == Status.completed) {
                                  final data = categoryEditController.userStockRes.value.data;

                                  if (data == null || data['data'] == null || data['data'] is! List) {
                                    return const SizedBox(
                                      height: 200,
                                      // child: Center(
                                      //   child: Text('Không có dữ liệu'),
                                      // ),
                                    );
                                  }

                                  final List dataList = data['data'];

                                  if (dataList.isEmpty) {
                                    return const SizedBox(
                                      height: 200,
                                      child: Center(
                                        child: Text('Danh sách trống'),
                                      ),
                                    );
                                  }

                                  return ListView.builder(
                                    itemCount: dataList.length,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      dynamic item = dataList[index];

                                      print(item);

                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 12),
                                        child: Slidable(
                                          endActionPane: ActionPane(
                                            motion: const DrawerMotion(),
                                            extentRatio: 0.257,
                                            children: [
                                              CustomSlidableAction(
                                                padding: EdgeInsets.zero,
                                                backgroundColor: Colors.transparent,
                                                onPressed: (_) {
                                                },
                                                child: GestureDetector(
                                                  onTap: () {
                                                    _showError(item['id'], arguments['portFolioId']);
                                                  },
                                                  child: Container(
                                                    width: 80,
                                                    height: 40,
                                                    padding: EdgeInsets.all(8),
                                                    decoration: BoxDecoration(
                                                      color: ColorApp.colorRed,
                                                      borderRadius: BorderRadius.circular(6),
                                                    ),
                                                    child: SvgPicture.asset(
                                                      'assets/icons/trash.svg',
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          child: CategoryFollowItem(item: item, checkAdmin: true,),
                                        ),
                                      );
                                    },
                                  );
                                }

                                return SizedBox();
                              }
                          ),
                        ],
                      ),
                    )
                  ),
                  Visibility(
                    visible: _currentIndex == 1 ? true : false,
                    child:
                    Container(
                      color: Colors.white,
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Thông tin danh mục',
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              fontWeight: FontWeight.w600
                            ),
                          ),
                          SizedBox(height: 16),
                          const Text(
                            'Ảnh danh mục',
                            style: TextStyle(
                              color: ColorApp.textPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.43,
                            ),
                          ),
                          SizedBox(height: 6),
                          Obx(
                              () {
                                return Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  clipBehavior: Clip.hardEdge,
                                  child: Stack(
                                    clipBehavior: Clip.hardEdge,
                                    children: [
                                      if(categoryEditController.image.value != '') ...[
                                        Image.network(
                                          categoryEditController.image.value,
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) => Image.asset(
                                            'assets/images/image.png',
                                            width: 100,
                                            height: 100,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Positioned(
                                            left: 0,
                                            right: 0,
                                            bottom: 0,
                                            child: GestureDetector(
                                              onTap: () {
                                                _pickImageFromGallery();
                                              },
                                              child: Container(
                                                width: double.infinity,
                                                height: 24,
                                                color: Color.fromRGBO(152, 100, 255, 0.5),
                                                child: SvgPicture.asset('assets/icons/camera.svg'),
                                              ),
                                            )
                                        )
                                      ] else Center(
                                          child: GestureDetector(
                                            onTap: () {
                                              _pickImageFromGallery();
                                            },
                                            child: SvgPicture.asset('assets/icons/camera-2.svg'),
                                          )
                                      )

                                    ],
                                  ),
                                );
                              }

                          ),
                          SizedBox(height: 16),
                          Obx(
                              () {
                                _titleController.text = categoryEditController.portFolioRes.value.data?['title'] ?? '';

                                return TextInputContainer(
                                  controller: _titleController,
                                  label: 'Tên danh mục',
                                  textHint: 'Nhập tên danh mục',
                                  requiredValue: false,
                                  event: () {},
                                  sizeLabel: 14,
                                  borderColor: ColorApp.borderColor10,
                                  colorLabel: ColorApp.textPrimary,
                                  weightLabel: FontWeight.w600,
                                  radius: 6,
                                );
                              }
                          ),
                          SizedBox(height: 16),
                          Obx(
                              () {
                                _feeController.text = categoryEditController.portFolioRes.value.data?['fee'].toString() ?? '';

                                return TextInputContainer(
                                  controller: _feeController,
                                  label: 'Phí theo dõi',
                                  textHint: 'Nhập phí theo dõi',
                                  requiredValue: false,
                                  event: () {},
                                  sizeLabel: 14,
                                  borderColor: ColorApp.borderColor10,
                                  colorLabel: ColorApp.textPrimary,
                                  weightLabel: FontWeight.w600,
                                  radius: 6,
                                );
                              }
                          ),
                          SizedBox(height: 16),
                          const Text('Số lượng người theo dõi tối đa',
                            style: TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                fontWeight: FontWeight.w600
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    Container(
                                      height: 46,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(6),
                                          bottomLeft: Radius.circular(6),
                                        ),
                                        border: Border.all(
                                          color: ColorApp.borderColor10,
                                          width: 1,
                                        ),
                                        color: Colors.transparent,
                                      ),
                                      child: Obx(
                                          () {
                                            _quantityController.text = categoryEditController.portFolioRes.value.data?['limit_followers'].toString() ?? '';

                                            return TextField(
                                              controller: _quantityController,
                                              onTapOutside: (event) =>
                                                  FocusManager.instance.primaryFocus?.unfocus(),
                                              cursorColor: ColorApp.textGrey,
                                              style: const TextStyle(color: ColorApp.textPrimary),
                                              textAlignVertical: TextAlignVertical.center,
                                              textAlign: TextAlign.left,
                                              onChanged: (value) {
                                                if (value.isNotEmpty) {
                                                  final int? intValue = int.tryParse(value);
                                                  if (intValue != null && intValue > limitFollowing!) {
                                                    _quantityController.text = '$limitFollowing';
                                                    _quantityController.selection = TextSelection.fromPosition(
                                                      TextPosition(offset: _quantityController.text.length),
                                                    );
                                                  }
                                                }
                                              },
                                              decoration: const InputDecoration(
                                                isDense: true,
                                                hintText: 'Nhập số người theo dõi',
                                                hintStyle: TextStyle(
                                                  color: ColorApp.textGrey,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                                contentPadding: EdgeInsets.fromLTRB(14, 0, 60, 0),
                                                border: InputBorder.none,
                                              ),
                                            );
                                          }
                                      ),
                                    ),
                                    // Positioned(
                                    //     top: 0,
                                    //     right: 0,
                                    //     child: TextButton(
                                    //       onPressed: () {},
                                    //       child: const Text(
                                    //         'Đặt lại',
                                    //         style: TextStyle(
                                    //           fontSize: 14,
                                    //           height: 1.71,
                                    //           fontWeight: FontWeight.w500,
                                    //           color: ColorApp.main,
                                    //           letterSpacing: -0.2
                                    //         ),
                                    //       )
                                    //     )
                                    // )
                                  ],
                                )
                              ),
                              Container(
                                height: 46,
                                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(6),
                                    bottomRight: Radius.circular(6),
                                  ),
                                  border: Border.all(
                                    color: ColorApp.borderColor10,
                                    width: 1,
                                  ),
                                  color: ColorApp.backgroundGrey10,
                                ),
                                child:  Text(
                                  'MAX ${limitFollowing}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    height: 1.71,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.2,
                                    color: ColorApp.textGrey5
                                  ),
                                ),
                              )
                            ],
                          ),
                          const Text(
                            'VIP hiện tại của bạn là VIP 1 (tối đa 10 followers/danh mục). Số followers = cấp VIP x 10. Ví dụ: VIP 2 tối đa 20 followers/danh mục.',
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.71,
                              color: ColorApp.textGrey2
                            ),
                            textAlign: TextAlign.left,
                          ),
                          RichText(
                            textAlign: TextAlign.left,
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Nạp G ',
                                  style: TextStyle(
                                    fontFamily: 'Be Vietnam',
                                    fontSize: 14,
                                    height: 1.71,
                                    color: ColorApp.colorOrange2,
                                    fontWeight: FontWeight.w700
                                  ),
                                ),
                                TextSpan(
                                  text: 'để nâng cấp VIP và tăng số người theo dõi tối đa.',
                                  style: TextStyle(
                                    fontFamily: 'Be Vietnam',
                                    fontSize: 14,
                                    height: 1.71,
                                    color: ColorApp.textGrey2
                                  ),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Obx(
                              () {
                                _desController.text = categoryEditController.portFolioRes.value.data?['description'] ?? '';

                                return TextAreaContainer(
                                  controller: _desController,
                                  label: 'Mô tả',
                                  textHint: 'Miêu tả về danh mục hoặc giới thiệu về kinh nghiệm của bạn',
                                  requiredValue: false,
                                  event: () {},
                                  sizeLabel: 14,
                                  borderColor: ColorApp.borderColor10,
                                  colorLabel: ColorApp.textPrimary,
                                  weightLabel: FontWeight.w600,
                                );
                              }
                          ),
                          const SizedBox(height: 56),
                          Container(
                            width: double.infinity,
                            child: ButtonPrimary(
                              title: 'Lưu thông tin',
                              background: ColorApp.main,
                              event: () {
                                categoryEditController.handleEditPortFolio(categoryEditController.portFolioRes.value.data?['id'], _titleController.text, _desController.text, categoryEditController.image.value, _feeController.text, _quantityController.text);
                              },
                              radius: 12
                            ),
                          ),
                          const SizedBox(height: 23),
                        ],
                      ),
                    )
                  ),

                ],
              ),
            ),
          ],
        )
    );
  }


}