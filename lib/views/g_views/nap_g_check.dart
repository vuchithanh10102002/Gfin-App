import 'dart:io';
import 'dart:ui';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gfin/configs/configs.dart';
import 'package:gfin/controllers/app_controllers/user_controller.dart';
import 'package:gfin/controllers/package_controllers/nap_g_controller.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:image_picker/image_picker.dart';

import '../../utils/colorApp.dart';
import '../widgets/button_primary.dart';
import 'package:url_launcher/url_launcher.dart';

class NapGCheck extends StatelessWidget {
  NapGCheck({super.key, required this.item});
  dynamic item;
  final NapGController napGController = Get.put(NapGController());
  final UserController userController = Get.find<UserController>();


  Future<void> _pickImageFromGallery() async {
    final returnedImage = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (returnedImage == null) return;
    printInfo(info: returnedImage.path);
    napGController.handleUploadImage(File(returnedImage.path));
  }

  Future<void> _openYoutube() async {
    Uri _youtubeUri = Uri.parse(Configs.youtubeLink);
    if (await canLaunchUrl(_youtubeUri)) {
      await launchUrl(_youtubeUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return
      ScreenContainer(
        bg_color: Colors.white,
        // button_title: 'Xác nhận',
        // button_color: ColorApp.colorYellow,
        // event: () {
        //
        // },
        title: 'Nạp G',
        widget: SingleChildScrollView(
          physics: const ScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 1, color: ColorApp.borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Container(
                    //   padding: const EdgeInsets.all(16),
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(12),
                    //     color: const Color(0xFF27292D),
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       Image.asset('assets/icons/thanh-toan-1.png'),
                    //       const SizedBox(width: 16),
                    //       Expanded(
                    //         child: Text(
                    //           'Nạp tiền bằng tài khoản ngân hàng',
                    //           style: const TextStyle(
                    //             fontSize: 16,
                    //             fontWeight: FontWeight.w400,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: RichText(
                        text: TextSpan(
                          text: 'Bước 1: ',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: ColorApp.textPrimary
                          ),
                          children: [
                            TextSpan(
                              text: 'Quét mã/ Chuyển tiền:',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: ColorApp.textPrimary
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Image.asset(
                        'assets/images/bank.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: ColorApp.borderColor,
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Bạn đang nạp ${item['title']}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            width: 1,
                            color: const Color(0xFFFF6E47),
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              '${item['title']}:',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              '${item['price']}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ).copyWith(
                                color: const Color(0xFFFF6E47),
                              ),
                            ),
                            const Spacer(),
                            SvgPicture.asset('assets/icons/coin.svg', width: 24,),
                            const SizedBox(width: 8),
                            Text(
                              '${item['g_point']}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFFDDD48),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: ColorApp.borderColor,
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: RichText(
                        text: TextSpan(
                          text: 'Bước 2 (quan trọng): ',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: ColorApp.textPrimary
                          ),
                          children: [
                            TextSpan(
                              text: 'Nhập nội dung chuyển khoản với cú pháp:',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: 'Gfin [${userController.userRes.value.data?.phone}]'));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Đã copy')),
                          );
                        },
                        child: Container(
                          width: Get.width * 0.7,
                          padding: const EdgeInsets.all(16),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: const Border.symmetric(
                              horizontal:
                              BorderSide(width: 1, color: ColorApp.borderColor3),
                            ),
                          ),
                          child: Text(
                            'Gfin [${userController.userRes.value.data?.phone}]',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        textAlign: TextAlign.center,
                        'Các giao dịch không nhập nội dung chuyển tiền, hoặc nhập không đúng nội dung theo yêu cầu sẽ không được cộng xu tự động.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: ColorApp.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () {
                          _openYoutube();
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset('assets/icons/nap-g.svg'),
                            const SizedBox(width: 8),
                            Text(
                              'Xem hướng dẫn',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ).copyWith(
                                color: const Color(0xFFFF6E47),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: ColorApp.borderColor,
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: 'Bước 3: ',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: ColorApp.textPrimary
                              ),
                              children: [
                                TextSpan(
                                  text: 'Check trạng thái chuyển tiền:',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                      color: ColorApp.textPrimary
                                  ),
                                )
                              ],
                            ),
                          ),
                          // const SizedBox(height: 12),
                          // Align(
                          //   alignment: Alignment.center,
                          //   child: Image.asset(
                          //       'assets/images/nap-g-linh-vat.png'),
                          // ),
                          const SizedBox(height: 20),
                          Align(
                            alignment: Alignment.center,
                            child: Text(
                              'Nạp G thành công',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ).copyWith(
                                color: const Color(0xFF2EE56B),
                              ),
                            ),
                          ),
                          // const SizedBox(height: 20),
                          // Align(
                          //   alignment: Alignment.center,
                          //   child: SizedBox(
                          //     width: Get.width * 0.6,
                          //     child: const Text(
                          //       textAlign: TextAlign.center,
                          //       'Bạn vừa nạp thành công 30.000 vnđ tương ứng với 30G',
                          //       style: TextStyle(
                          //         fontSize: 14,
                          //         fontWeight: FontWeight.w400,
                          //         color: ColorApp.textPrimary,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          const SizedBox(height: 20),
                          const Text(
                            'Khu vực tải ảnh',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: ColorApp.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          SizedBox(
                            width: double.infinity,
                            child: DottedBorder(
                              color: ColorApp.borderColor3,
                              borderType: BorderType.RRect,
                              radius: const Radius.circular(8),
                              strokeWidth: 1,
                              dashPattern: const [8, 4],
                              child: Stack(
                                children: [
                                  Obx(
                                      () {
                                        if(napGController.isUploadingAvatar.value) {
                                          return Container(
                                            padding: EdgeInsets.symmetric(vertical: 30),
                                            child: Center(
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    width: 50,
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius: BorderRadius.circular(25),
                                                    ),
                                                    child: const Center(
                                                      child: SizedBox(
                                                        width: 30,
                                                        height: 30,
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 3,
                                                          valueColor: AlwaysStoppedAnimation<Color>(ColorApp.main),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: 12),
                                                  const Text(
                                                    'Đang tải lên...',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        }

                                        if(napGController.image.value == '' && !napGController.isUploadingAvatar.value) {
                                          return GestureDetector(
                                            onTap: () {
                                              _pickImageFromGallery();
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(20),
                                              child: Column(
                                                children: [
                                                  SvgPicture.asset('assets/icons/upload-image.svg'),
                                                  SizedBox(height: 10),
                                                  const Text(
                                                    'Tải lên ảnh chụp chuyển khoản để đợi duyệt',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w400,
                                                      color: ColorApp.textPrimary,
                                                    ),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        }

                                        return Container(
                                          width: double.infinity,
                                          height: 198,
                                          clipBehavior: Clip.hardEdge,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12),
                                            // border: Border.all(width: 1, color: ColorApp.borderColor16),
                                          ),
                                          child: Image.network(
                                            napGController.image.value,
                                            // fit: BoxFit.cover,
                                            loadingBuilder: (context, child, loadingProgress) {
                                              if (loadingProgress == null) return child;
                                              return Container(
                                                color: Colors.grey[100],
                                                child: Center(
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      CircularProgressIndicator(
                                                        value: loadingProgress.expectedTotalBytes != null
                                                            ? loadingProgress.cumulativeBytesLoaded /
                                                            loadingProgress.expectedTotalBytes!
                                                            : null,
                                                        valueColor: AlwaysStoppedAnimation<Color>(ColorApp.main),
                                                      ),
                                                      SizedBox(height: 8),
                                                      const Text(
                                                        'Đang tải ảnh...',
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color: ColorApp.colorGrey5,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                color: Colors.grey[200],
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(
                                                      Icons.error_outline,
                                                      size: 40,
                                                      color: Colors.red[400],
                                                    ),
                                                    SizedBox(height: 8),
                                                    Text(
                                                      'Lỗi tải ảnh',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: Colors.red[600],
                                                      ),
                                                    ),
                                                    SizedBox(height: 4),
                                                    const Text(
                                                      'Nhấn để thử lại',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        color: ColorApp.colorGrey5,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        );
                                      }
                                  ),
                                  Obx(
                                      () {
                                        if(napGController.image.value != '' && !napGController.isUploadingAvatar.value) {
                                          return Positioned.fill(
                                            child: Align(
                                              alignment: Alignment.center,
                                              child: GestureDetector(
                                                onTap: () {
                                                  _pickImageFromGallery();
                                                },
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(100),
                                                  child: BackdropFilter(
                                                    filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
                                                    child: Container(
                                                      width: 40,
                                                      height: 40,
                                                      decoration: BoxDecoration(
                                                        color: const Color.fromRGBO(0, 0, 0, 0.2),
                                                        borderRadius: BorderRadius.circular(100),
                                                      ),
                                                      child: Center(
                                                        child: SvgPicture.asset(
                                                          'assets/icons/upload-2.svg',
                                                          width: 20,
                                                          height: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        }

                                        return SizedBox();
                                      }
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ButtonPrimary(
                          title: 'Xác nhận',
                          background: ColorApp.colorYellow,
                          event: () {

                            napGController.handleNapG(item['id']);
                          },
                          textSize: 16
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        )
    );
  }

}