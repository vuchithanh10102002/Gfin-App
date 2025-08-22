import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/report_controllers/report_controller.dart';
import 'package:get/get.dart';

import '../../utils/colorApp.dart';

class PopupReportUser extends StatefulWidget {
  final int id;

  const PopupReportUser({
    Key? key, required this.id,
  });

  @override
  State<PopupReportUser> createState() => _PopupReportState();
}

class _PopupReportState extends State<PopupReportUser> {
  final ReportController reportController = Get.put(ReportController());

  final List<String> listReasons = [
    'Vi phạm quy định',
    'Spam',
    'Khác'
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Báo cáo vi phạm',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: IconButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: SvgPicture.asset(
                    'assets/icons/icon-x.svg',
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Hãy chọn vấn đề:',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
            SizedBox(height: 12),
            Container(
              child: Column(
                children: [
                  ...listReasons.map((key) => reasonItem(key)),
                  Obx(
                          () {
                        bool showTextField = reportController.selectedReport.value == 'Khác';
                        if(showTextField) {
                          return Column(
                            children: [
                              SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0, horizontal: 0),
                                child: TextField(
                                  style: const TextStyle(
                                    fontSize: 14,
                                  ),
                                  maxLines: 3,
                                  decoration: InputDecoration(
                                    hintText: "Lý do của bạn",
                                    hintStyle: const TextStyle(
                                        color: ColorApp.colorGrey),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide:
                                      BorderSide(color: Colors.grey),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(color: ColorApp.main),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onChanged: (String value) {
                                    reportController.content.value = value;
                                  },
                                ),
                              )
                            ],
                          );
                        } else {
                          return SizedBox();
                        }
                      }
                  )
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: button(
                    title: 'Hủy',
                    backgroundColor: Colors.transparent,
                    textColor: ColorApp.main,
                    event: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: button(
                    title: 'Gửi đi',
                    backgroundColor: ColorApp.main,
                    textColor: Colors.white,
                    event: () {
                      reportController.handleSendReportUser(widget.id);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      )
      ,
    );
  }

  Widget reasonItem(String value) {
    return Obx(
        () {
          bool isSelected = reportController.selectedReport.value == value;

          return GestureDetector(
            onTap: () {
              reportController.selectedReport.value = value;
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Row(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ColorApp.main,
                        width: 1.5,
                      ),
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? ColorApp.main
                            : Colors.transparent,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF495057),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
    );
  }

  Widget button({
    required String title,
    required Color backgroundColor,
    required Color textColor,
    void Function()? event,
  }) {
    return FilledButton(
      onPressed: event,
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        minimumSize: Size.zero,
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textColor
        ),
      ),
    );
  }

}