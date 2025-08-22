import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gfin/controllers/home_controllers/category_views/sort_controller.dart';
import 'package:get/get.dart';


import '../../services/response/api_status.dart';
import '../../utils/colorApp.dart';
import '../widgets/text_input_container.dart';


class PopupSelectUser extends StatefulWidget {
  @override
  State<PopupSelectUser> createState() => _PopupSelectUserState();
}

class _PopupSelectUserState extends State<PopupSelectUser> {
  final SortController sortController = Get.find<SortController>();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: width - 15,
          maxHeight: 308,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Chọn chủ danh mục',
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
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: ColorApp.borderColor,
                    width: 1,
                  ),
                  // color: readOnly ? ColorApp.backgroundGrey3 : Colors.transparent,
                ),
                height: 46,
                child: Row(
                  children: [
                    Expanded(
                      child:
                      TextField(
                        // controller: controller,
                        cursorColor: ColorApp.textGrey,
                        style: const TextStyle(color: ColorApp.textPrimary),
                        textAlignVertical: TextAlignVertical.center,
                        textAlign: TextAlign.left,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: 'Tìm kiếm',
                          hintStyle: const TextStyle(
                            color: ColorApp.textGrey,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: width * 0.03,
                          ),
                        ),
                        onSubmitted: (value) {
                          sortController.selectedUserIds.value = [];
                          sortController.fetchSearchUser(value);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1, color: ColorApp.borderColor)
                  ),
                  child: Obx(
                      () {
                        if (sortController.userListRes.value.status == Status.loading) {
                          return Container(
                            padding: const EdgeInsets.all(16),
                            alignment: Alignment.center,
                            child: const CircularProgressIndicator(
                              color: ColorApp.main,
                            ),
                          );
                        }

                        return ListView.builder(
                          // controller: _scrollController,
                          itemCount: sortController.userListRes.value.data?.length,
                          physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics(),
                          ),
                          itemBuilder: (context, index) {
                            dynamic item = sortController.userListRes.value.data?[index];
                            bool isSelected = sortController.selectedUserIds.value.contains(item['id']);

                            return Padding(
                              padding: EdgeInsets.only(bottom: 16, left: 10, right: 10),
                              child: GestureDetector(
                                onTap: () async {
                                  setState(() {
                                    if (isSelected) {
                                      sortController.selectedUserIds.value.remove(item['id']);
                                      sortController.selectedUserTitles.value.remove(item['fullname']);
                                    } else {
                                      sortController.selectedUserIds.value.add(item['id']);
                                      sortController.selectedUserTitles.value.add(item['fullname']);
                                    }

                                    sortController.selectedUserIds.refresh();
                                    sortController.selectedUserTitles.refresh();
                                  });
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 30,
                                          height: 30,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(40)
                                          ),
                                          child: item['avatar'] != null &&
                                              item['avatar'].isNotEmpty
                                              ? Image.network(
                                            item['avatar'],
                                            errorBuilder: (context, error, stackTrace) => Image.asset(
                                              'assets/images/user.png',
                                            ),
                                          )
                                              : Image.asset('assets/images/user.png'),
                                        ),
                                        SizedBox(width: 12),
                                        Text(
                                          item['fullname'],
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: -0.28,
                                            height: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected
                                              ? ColorApp.main
                                              : Colors.grey.shade400,
                                          width: 2,
                                        ),
                                        color: isSelected
                                            ? ColorApp.main
                                            : Colors.transparent,
                                      ),
                                      child: isSelected
                                          ? const Icon(
                                        Icons.check,
                                        size: 12,
                                        color: Colors.white,
                                      )
                                          : null,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                  )
                  ,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}