import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../utils/helper.dart';

void showDialogSuccess({
  required String text,
  Future<void> Function()? event,
}) {
  // final RxBool isLoading = false.obs;
  WidgetsBinding.instance.addPostFrameCallback((_) {
    Get.dialog(
      barrierDismissible: false,
      Center(
        child: Container(
          width: Get.width * 0.8,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(
              Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Material(
              color: Colors.transparent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        style: IconButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        icon: SvgPicture.asset(
                          'assets/icons/close.svg',
                        ),
                      ),
                    ],
                  ),
                  // Text(
                  //   'Có lỗi rồi!',
                  //   style: TextThemes.text16_600,
                  // ),
                  // const SizedBox(height: 16),
                  Center(
                    child: Image.asset(
                      'assets/images/success1.png',
                      height: 64,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    Helper.errorMessage(text),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  });
}
