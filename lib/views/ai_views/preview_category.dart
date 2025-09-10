import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:image_picker/image_picker.dart';
import '../../app/routes.dart';
import '../../controllers/ai_controllers/category_create_controller.dart';
import '../../controllers/ai_controllers/stock_add_controller.dart';
import '../../controllers/home_controllers/category_controllers/category_controller.dart';
import '../../services/response/api_status.dart';
import '../../utils/colorApp.dart';
import 'package:get/get.dart';

import '../element/category_follow_item.dart';
import '../widgets/button_primary.dart';
import '../widgets/text_area_container.dart';
import '../widgets/text_input_container.dart';

class PreviewCategory extends StatefulWidget {
  @override
  _PreviewCategoryState createState() => _PreviewCategoryState();
}

class _PreviewCategoryState extends State<PreviewCategory> {
  final CategoryCreateController _categoryCreateController = Get.find<CategoryCreateController>();
  final CategoryController categoryController = Get.find<CategoryController>();
  final StockAddController stockAddController = Get.put(StockAddController());

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _desController = TextEditingController();
  final TextEditingController _feeController = TextEditingController();

  final arguments = Get.arguments;
  List<dynamic> stockData = [];
  List<String> stockIds = [];

  List<Widget> items = List.generate(8, (index) => CategoryFollowItem(item: null,));


  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() async {
    // Khởi tạo stockData từ selectedItemStocks (copy để tránh reference)
    stockData = List.from(_categoryCreateController.selectedItemStocks.value);
    stockIds = List.from(_categoryCreateController.selectedStock.value);

    // Xử lý arguments
    if (arguments != null) {
      if (arguments['portFolioId'] != null) {
        await categoryController.handleGetPortfolioById(arguments['portFolioId']);
        _updateControllersFromPortfolio();
      }

      if (arguments['stockList'] != null) {
        setState(() {
          stockData.addAll(arguments['stockList']);
        });
      }
      //
      // if (arguments['stockIds'] != null) {
      //   stockIds.addAll(arguments['stockIds']);
      // }
    }
  }

  void _updateControllersFromPortfolio() {
    // Update image
    final imageUrl = categoryController.portFolioByIdRes.value.data?['image'] ?? '';
    if (_categoryCreateController.image.value != imageUrl) {
      _categoryCreateController.image.value = imageUrl;
    }

    // Update text controllers
    final title = categoryController.portFolioByIdRes.value.data?['title'] ?? '';
    if (_titleController.text != title) {
      _titleController.text = title;
    }

    final fee = categoryController.portFolioByIdRes.value.data?['fee']?.toString() ?? '';
    if (_feeController.text != fee) {
      _feeController.text = fee;
    }

    final description = categoryController.portFolioByIdRes.value.data?['description'] ?? '';
    if (_desController.text != description) {
      _desController.text = description;
    }
  }

  Future<void> _pickImageFromGallery() async {
    final returnedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;
    printInfo(info: returnedImage.path);
    _categoryCreateController.handleUploadImage(File(returnedImage.path));
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            centerTitle: true,
            backgroundColor: Colors.transparent,
            title: const Text(
              'Xem trước',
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
                },
                icon: SvgPicture.asset('assets/icons/back.svg'),
              ),
            ),
          ),
          body: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Danh sách mã cổ phiếu',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.5
                            ),
                          ),
                          SizedBox(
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
                                  Get.back();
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
                        ],
                      ),
                      SizedBox(height: 16),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Mã CP/Sàn GD',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1,
                                color: ColorApp.textGrey2
                            ),
                          ),
                          Text(
                            'Giá hiện tại',
                            style: TextStyle(
                                fontSize: 12,
                                height: 1,
                                color: ColorApp.textGrey2
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Container(
                        height: stockData.length > 5 ? 325 : null,
                        child: ListView.builder(
                          itemCount: stockData.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            if(_categoryCreateController.stockListRes.value.status == Status.loading) {
                              return const SizedBox(
                                height: 200,
                                child: Center(
                                  child: CircularProgressIndicator(color: ColorApp.main),
                                ),
                              );
                            }

                            final item = stockData[index];

                            return Container(
                              margin: EdgeInsets.only(bottom: 8),
                              height: 40,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                      width: 60,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(item['symbol'],
                                            style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                                height: 1,
                                                letterSpacing: 1.44
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(2),
                                                color: ColorApp.backgroundGrey3
                                            ),
                                            child: Text(item['exchange_code'],
                                              style: const TextStyle(
                                                  fontSize: 8,
                                                  height: 1,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: 0.16,
                                                  color: ColorApp.textGrey3
                                              ),
                                            ),
                                          )
                                        ],
                                      )
                                  ),
                                  Text(
                                    item['current_value'],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      height: 1,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 0.28,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 10,
                  color: Color.fromRGBO(118, 118, 128, 0.12),
                ),
                Container(
                  color: Colors.white,
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 16),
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
                          () => Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: ColorApp.backgroundPurple
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: Stack(
                              clipBehavior: Clip.hardEdge,
                              children: [
                                if(_categoryCreateController.image.value != '') ...[
                                  Image.network(
                                    _categoryCreateController.image.value,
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
                                      child: Container(
                                        width: double.infinity,
                                        height: 24,
                                        color: Color.fromRGBO(152, 100, 255, 0.5),
                                        child: GestureDetector(
                                          onTap: () {
                                            if(arguments == null) {
                                              _pickImageFromGallery();
                                            } else {
                                              if(arguments['stockAdd'] == null && arguments['stockEdit'] == null) {
                                                _pickImageFromGallery();
                                              }
                                            }


                                          },
                                          child: SvgPicture.asset('assets/icons/camera.svg'),
                                        ),
                                      )
                                  ),
                                ] else
                                  Center(
                                      child: GestureDetector(
                                        onTap: () {
                                          if(arguments == null) {
                                            _pickImageFromGallery();
                                          }
                                          if(arguments != null && (arguments['stockAdd'] == null || arguments['stockEdit'] == null)) {
                                            _pickImageFromGallery();
                                          }
                                        },
                                        child: SvgPicture.asset('assets/icons/camera-2.svg'),
                                      )
                                  )
                              ],
                            ),
                          )
                      ),
                      SizedBox(height: 16),
                      TextInputContainer(
                        controller: _titleController,
                        label: 'Tên danh mục',
                        textHint: 'Nhập tên danh mục',
                        requiredValue: true,
                        event: () {},
                        sizeLabel: 14,
                        borderColor: ColorApp.borderColor10,
                        colorLabel: ColorApp.textPrimary,
                        weightLabel: FontWeight.w600,
                        radius: 6,
                        readOnly: arguments != null && (arguments['stockAdd'] != null || arguments['stockEdit'] != null) ? true : false,
                      ),
                      SizedBox(height: 16),
                      TextInputContainer(
                        controller: _feeController,
                        label: 'Phí theo dõi',
                        textHint: 'Nhập phí theo dõi',
                        requiredValue: true,
                        event: () {},
                        sizeLabel: 14,
                        borderColor: ColorApp.borderColor10,
                        colorLabel: ColorApp.textPrimary,
                        weightLabel: FontWeight.w600,
                        radius: 6,
                        readOnly: arguments != null && (arguments['stockAdd'] != null || arguments['stockEdit'] != null) ? true : false,
                      ),
                      const SizedBox(height: 16),
                      TextAreaContainer(
                        controller: _desController,
                        label: 'Mô tả',
                        textHint: 'Miêu tả về danh mục hoặc giới thiệu về kinh nghiệm của bạn',
                        requiredValue: false,
                        event: () {},
                        sizeLabel: 14,
                        borderColor: ColorApp.borderColor10,
                        colorLabel: ColorApp.textPrimary,
                        weightLabel: FontWeight.w600,
                        readOnly: arguments != null && (arguments['stockAdd'] != null || arguments['stockEdit'] != null) ? true : false,
                      ),
                      const SizedBox(height: 19),
                      Container(
                        width: double.infinity,
                        child: ButtonPrimary(
                            title: 'Hoàn thành',
                            background: ColorApp.main,
                            event: () {
                              if(arguments != null && arguments['stockAdd'] != null) {
                                stockAddController.handleStockAdd(arguments['portFolioId'], stockIds);
                              } else if(arguments != null && arguments['stockEdit'] != null) {
                                stockAddController.handleStockAdd(arguments['portFolioId'], stockIds, checkEdit: arguments['stockEdit']);
                              } else {
                                _categoryCreateController.handlePortfolioAdd(_titleController.text, _feeController.text, _desController.text);
                              }
                            },
                            radius: 12
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
    );
  }
}