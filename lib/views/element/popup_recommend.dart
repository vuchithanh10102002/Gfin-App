import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/notify_controllers/recommend_controller.dart';
import 'package:gfin/views/widgets/button_primary.dart';
import 'package:gfin/views/widgets/text_area_container.dart';
import 'package:get/get.dart';

import '../../utils/colorApp.dart';
import '../widgets/text_input_container.dart';

class PopupRecommend extends StatefulWidget {
  final bool initialValue;
  final int portfolioId;
  final int stockId;

  const PopupRecommend({
    Key? key, required this.initialValue, required this.portfolioId, required this.stockId
  });

  @override
  State<PopupRecommend> createState() => _PopupRecommendState();
}

class _PopupRecommendState extends State<PopupRecommend> {
  final RecommendController recommendController = Get.put(RecommendController());


  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  late bool isSwitched;

  @override
  void initState() {
    super.initState();
    isSwitched = widget.initialValue;
  }

  void _toggleSwitch() {
    setState(() {
      isSwitched = !isSwitched;
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    print(widget.portfolioId);
    print(widget.stockId);
    return
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: width - 15,
            // maxHeight: 257,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Gửi khuyến nghị',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          height: 1.55
                        ),
                      ),
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () => Navigator.of(context).pop(),
                            icon: SvgPicture.asset(
                              'assets/icons/icon-x.svg',
                            )
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 16),
                TextInputContainer(
                  controller: titleController,
                  label: 'Tiêu đề',
                  textHint: '',
                  requiredValue: false,
                  // error: _loginViewModel.formError.value.email.isNotEmpty,
                  // errorText: _loginViewModel.formError.value.email,
                  event: () {},
                  sizeLabel: 14,
                  borderColor: ColorApp.borderColor10,
                  radius: 6,
                ),
                SizedBox(height: 16),
                TextAreaContainer(
                  controller: contentController,
                  label: 'Nội dung thông báo',
                  textHint: '',
                  requiredValue: false,
                  event: () {},
                  borderColor: ColorApp.borderColor10,
                  radius: 6,
                  sizeLabel: 14,
                ),
                SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: _toggleSwitch,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 36,
                        height: 20,
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: isSwitched ? ColorApp.main : Color.fromRGBO(0, 0, 0, 0.1),
                        ),
                        child: AnimatedAlign(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          alignment: isSwitched ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            width: 16,
                            height: 16,
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isSwitched ? ColorApp.backgroundPurple : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tự động gửi thông báo',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1.43,
                              ),
                            ),
                            Text(
                              'Thông báo khi vào ngưỡng mua',
                              style: TextStyle(
                                fontSize: 12,
                                height: 1.66,
                                color: ColorApp.textGrey2
                              ),
                            )
                          ],
                        )
                    )
                  ],
                ),
                SizedBox(height: 16),
                ButtonPrimary(
                  title: 'Gửi đi',
                  event: () {
                    recommendController.handleSendRecommend(widget.portfolioId, widget.stockId, titleController.text, contentController.text);
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  height: 40,
                )
              ],
            ),
          ),
        ),
      );
  }

}