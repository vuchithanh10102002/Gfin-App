import 'dart:io';
import 'dart:ui';
import 'package:get/get.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/user_controllers/edit_controller.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'dart:math' as math;

import '../../../utils/colorApp.dart';
import '../../app/routes.dart';
import '../../controllers/app_controllers/user_controller.dart';
import '../element/popup_error.dart';
import '../element/popup_notify_cmt.dart';
import '../widgets/button_primary.dart';
import '../widgets/text_area_container.dart';
import '../widgets/text_input_container.dart';

class EditUser extends StatefulWidget {
  const EditUser({super.key});

  @override
  _EditUserState createState() => _EditUserState();
}

class _EditUserState extends State<EditUser> {
  final List<String> itemsSelect = ['Option 1', 'Option 2', 'Option 3'];
  String? selectedValue;
  bool isDropdownOpened = false;
  EditController editController = Get.put(EditController());

  Future<void> _pickImageFromGallery(int type) async {
    final returnedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 85, // Compress image
      maxWidth: 800,
      maxHeight: 800,
    );

    if (returnedImage == null) return;

    printInfo(info: returnedImage.path);
    editController.handleUploadImage(File(returnedImage.path), type);
  }

  // Method để chọn ảnh từ gallery
  Future<void> _selectImageFromGallery() async {
    if (editController.isUploadingAvatar.value) {
      Get.snackbar(
        'Thông báo',
        'Vui lòng đợi upload ảnh hiện tại hoàn thành',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        icon: Icon(Icons.info, color: Colors.white),
      );
      return;
    }

    await _pickImageFromGallery(0);
  }

  // Widget hiển thị avatar với loading
  Widget _buildAvatarWidget() {
    return Obx(() => Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        border: Border.all(width: 2, color: ColorApp.colorPurple),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Avatar image
          editController.avatar.value.isNotEmpty
              ? Image.network(
            editController.avatar.value,
            fit: BoxFit.cover,
            width: 120,
            height: 120,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: 120,
                height: 120,
                color: Colors.grey[100],
                child: Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                        : null,
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(ColorApp.colorPurple),
                  ),
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) => Image.asset(
              'assets/images/user.png',
              fit: BoxFit.cover,
              width: 120,
              height: 120,
            ),
          )
              : Image.asset(
            'assets/images/user.png',
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),

          // Camera button/loading overlay
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: editController.canUploadAvatar
                  ? _selectImageFromGallery
                  : null,
              child: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8.5, sigmaY: 8.5),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 7),
                    color: editController.isUploadingAvatar.value
                        ? const Color.fromRGBO(152, 100, 255, 0.8)
                        : const Color.fromRGBO(152, 100, 255, 0.5),
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: Duration(milliseconds: 300),
                        child: editController.isUploadingAvatar.value
                            ? const SizedBox(
                          key: ValueKey('loading'),
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                            : SvgPicture.asset(
                          key: const ValueKey('camera'),
                          'assets/icons/camera.svg',
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }

  void _showPopup() {
    showDialog(
      context: context,
      builder: (context) => PopupNotifyCmt(
        message: 'Bạn có muốn thay đổi email của mình?',
        btnCancelText: 'Hủy',
        btnConfirmText: 'Xác nhận',
        onConfirm: () {
          Navigator.of(context).pop();
          Get.toNamed(Routes.editEmail);
        },
      ),
    );
  }

  void _showPopupDeleteUser() {
    showDialog(
      context: context,
      builder: (context) => PopupError(
        content: 'Bạn có muốn xóa tài khoản của mình?',
        title: 'Xóa tài khoản',
        textButton: 'Xác nhận',
        colorButton: ColorApp.colorRed,
        event: () async {
          Navigator.of(context).pop();
          await editController.handleDeleteAccount();
        },
        image: '',
      ),
    );
  }

  // Method để handle save
  void _handleSave() {
    editController.validate(
      editController.fullnameController.text,
      editController.phoneController.text,
      editController.nicknameController.text,
      editController.investmentExperienceController.text,
      editController.educationLevelController.text,
      editController.archievementController.text,
      editController.introductionController.text
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double appBarHeight = kToolbarHeight;
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    final double bodyHeight = screenHeight - appBarHeight - statusBarHeight;

    return ScreenContainer(
      bg_color: Colors.white,
      content_color: Colors.white,
      padding: 15,
      title: 'Thông tin tài khoản',
      widget: Container(
        height: bodyHeight,
        width: double.infinity,
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),

              // Avatar section
              const Text(
                'Ảnh đại diện',
                style: TextStyle(
                  color: ColorApp.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.33,
                ),
              ),
              SizedBox(height: 6),

              // Avatar widget với loading
              _buildAvatarWidget(),

              SizedBox(height: 16),

              // Full name field
              TextInputContainer(
                controller: editController.fullnameController,
                label: 'Họ và tên',
                textHint: 'Nhập họ và tên',
                requiredValue: true,
                event: () {},
                sizeLabel: 14,
                borderColor: ColorApp.borderColor10,
                colorLabel: ColorApp.textPrimary,
                weightLabel: FontWeight.w600,
                radius: 6,
              ),
              SizedBox(height: 16),

              // Email field (read-only)
              Stack(
                children: [
                  TextInputContainer(
                    controller: editController.emailController,
                    label: 'Email',
                    textHint: 'Nhập email',
                    requiredValue: true,
                    event: () {},
                    sizeLabel: 14,
                    borderColor: ColorApp.borderColor10,
                    colorLabel: ColorApp.textPrimary,
                    weightLabel: FontWeight.w600,
                    radius: 6,
                    readOnly: true,
                  ),

                  Positioned(
                    top: 23,
                    right: 0,
                    child: IconButton(
                      onPressed: _showPopup,
                      icon: SvgPicture.asset(
                        'assets/icons/update.svg',
                      )
                    )
                  )
                ]
              ),
              SizedBox(height: 16),

              // Phone field
              TextInputContainer(
                controller: editController.phoneController,
                label: 'Số điện thoại',
                textHint: 'Nhập số điện thoại',
                requiredValue: true,
                event: () {},
                sizeLabel: 14,
                borderColor: ColorApp.borderColor10,
                colorLabel: ColorApp.textPrimary,
                weightLabel: FontWeight.w600,
                radius: 6,
              ),
              SizedBox(height: 16),

              // Basic info section
              Text(
                'Thông tin cơ bản'.toUpperCase(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  height: 1.33,
                  color: ColorApp.textGrey2,
                ),
              ),
              SizedBox(height: 16),

              // Nickname field
              TextInputContainer(
                controller: editController.nicknameController,
                label: 'Nickname',
                textHint: 'Nhập nickname',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                borderColor: ColorApp.borderColor10,
                colorLabel: ColorApp.textPrimary,
                weightLabel: FontWeight.w600,
                radius: 6,
              ),
              SizedBox(height: 16),

              // Investment experience field
              TextInputContainer(
                controller: editController.investmentExperienceController,
                label: 'Kinh nghiệm đầu tư',
                textHint: 'Nhập kinh nghiệm đầu tư',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                borderColor: ColorApp.borderColor10,
                colorLabel: ColorApp.textPrimary,
                weightLabel: FontWeight.w600,
                radius: 6,
              ),
              SizedBox(height: 16),

              // Education level field
              TextInputContainer(
                controller: editController.educationLevelController,
                label: 'Trình độ học vấn',
                textHint: 'Nhập trình độ học vấn',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                borderColor: ColorApp.borderColor10,
                colorLabel: ColorApp.textPrimary,
                weightLabel: FontWeight.w600,
                radius: 6,
              ),
              SizedBox(height: 16),

              // Achievement field
              TextInputContainer(
                controller: editController.archievementController,
                label: 'Thành tựu đạt được',
                textHint: 'Nhập thành tựu đạt được',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                borderColor: ColorApp.borderColor10,
                colorLabel: ColorApp.textPrimary,
                weightLabel: FontWeight.w600,
                radius: 6,
              ),
              SizedBox(height: 16),

              // Introduction field
              TextAreaContainer(
                controller: editController.introductionController,
                label: 'Giới thiệu bản thân',
                textHint: 'Miêu tả về danh mục hoặc giới thiệu về kinh nghiệm của bạn',
                requiredValue: false,
                event: () {},
                sizeLabel: 14,
                borderColor: ColorApp.borderColor10,
                colorLabel: ColorApp.textPrimary,
                weightLabel: FontWeight.w600,
              ),
              SizedBox(height: 16),

              // Save button
              Container(
                width: double.infinity,
                child: Obx(() => ButtonPrimary(
                  title: editController.isUploadingAvatar.value
                      ? 'Đang tải ảnh...'
                      : 'Lưu chỉnh sửa',
                  background: editController.isUploadingAvatar.value
                      ? Colors.grey
                      : ColorApp.main,
                  event: editController.isUploadingAvatar.value
                      ? () {
                    Get.snackbar(
                      'Thông báo',
                      'Vui lòng đợi upload ảnh hoàn thành',
                      snackPosition: SnackPosition.TOP,
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                    );
                  }
                      : _handleSave,
                  radius: 12,
                )),
              ),
              SizedBox(height: 40),
              Center(
                child: TextButton(onPressed: _showPopupDeleteUser, child: const Text('Xóa tài khoản!', style: TextStyle(fontSize: 14, color: ColorApp.colorRed), textAlign: TextAlign.center,)),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Clean up nếu cần
    super.dispose();
  }
}