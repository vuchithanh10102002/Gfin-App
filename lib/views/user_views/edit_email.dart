import 'package:flutter/material.dart';

import '../../controllers/user_controllers/edit_controller.dart';
import '../widgets/screen_container.dart';
import '../widgets/text_input_container.dart';
import 'package:get/get.dart';


class EditEmail extends StatelessWidget {

  final EditController editController = Get.put(EditController());
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ScreenContainer(
      title: 'Cập nhật email',
      button_title: 'Xong',
      event: () {
        editController.validateEmail(emailController.text);
      },
      widget: Column(
        children: [
          const SizedBox(height: 24),
          Obx(
            () => TextInputContainer(
              controller: emailController,
              label: 'Email',
              textHint: 'Nhập email mới',
              requiredValue: true,
              error: editController.formError.value.email.isNotEmpty,
              errorText: editController.formError.value.email,
              event: () {},
            )
          )
        ],
      )
    );
  }

}