import 'package:flutter/material.dart';
import 'package:gfin/controllers/login_views_controller/password/accuracyOtpController.dart';
import 'package:gfin/views/widgets/screen_container.dart';
import 'package:pinput/pinput.dart';
import 'package:get/get.dart';

import '../../../utils/colorApp.dart';


class AccuracyOtpScreen extends StatefulWidget {
  const AccuracyOtpScreen({super.key});

  @override
  _AccuracyOtpScreenState createState() => _AccuracyOtpScreenState();
}


class _AccuracyOtpScreenState extends State<AccuracyOtpScreen> {
  bool checkSubmit = false;
  String strPin = '';
  final AccuracyOtpController _accuracyOtpController = Get.put(AccuracyOtpController());


  @override
  Widget build(BuildContext context) {

    final defaultPinTheme = PinTheme(
      width: 40,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        height: 1.2,
        color: ColorApp.main,
      ),
      decoration: BoxDecoration(
        color: ColorApp.backgroundGrey2,
        borderRadius: BorderRadius.circular(4),
      ),
    );


    return ScreenContainer(
      button_title: 'Xác thực', button_color: checkSubmit ? ColorApp.main : ColorApp.backgroundPurple,
      event: () {
        _accuracyOtpController.getAccuracyOtp(strPin);
      },
      title: '',
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text('Xác thực OTP',
              style: TextStyle(
                fontSize: 24,
                height: 1.3,
                fontWeight: FontWeight.w600
              ),
            ),
            const SizedBox(height: 4),
            const Text('Chúng tôi gửi mã gồm 6 chữ số tới gmail',
              style: TextStyle(
                  fontSize: 14,
                  height: 1.42,
              ),
            ),
            Obx(
              () => Text(
                _accuracyOtpController.email.value,
                style: const TextStyle(
                    fontSize: 14,
                    height: 1.42,
                    color: ColorApp.main
                ),
              )
            ),
            const SizedBox(height: 44),
            Center(
              child: Pinput(
                length: 6,
                defaultPinTheme: defaultPinTheme,
                showCursor: false,
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 9),
                      width: 24,
                      height: 2,
                      decoration: BoxDecoration(
                        color: ColorApp.main,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
                preFilledWidget: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    height: 2,
                    width: 24,
                    decoration: BoxDecoration(
                      color: ColorApp.borderColor2,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                onCompleted: (pin) {
                  setState(() {
                    checkSubmit = true;
                  });
                  strPin = pin;
                },
                onChanged: (value) {
                  setState(() {
                    checkSubmit = false;
                  });
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Bạn không nhận được mã?',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.42
                  ),
                ),
                const SizedBox(width: 4),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Gửi lại',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.42,
                      color: ColorApp.main
                    )
                  )
                )
              ],
            )
          ],
        )
    );
  }


}