import 'package:colizen/utils/text_style/text_style.dart';
import 'package:colizen/view/forgets_password/new_password/newPassword_controller.dart';
import 'package:colizen/widgets/costomtext_fromfilet/custom_text_fromfilet.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../chage_password/chage_password.dart';

class NewPassword extends StatelessWidget {
  const NewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NewpasswordController());
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextStyle.titletwo(
                title: "Create New Password",
                subtitle:
                    "Your password must be different \nfrom previous used password",
              ),
              SizedBox(height: 25),

              Obx(
                () => CustomTextField(
                  obscureText: controller.curretValue.value,
                  hint: "password",
                  prefixIcon: Icons.local_activity,
                  suffixIcon: GestureDetector(
                    onTap: () {
                      controller.toggle();
                    },
                    child: Icon(
                      controller.curretValue.value ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 15),
              Obx(
                    () => CustomTextField(
                  obscureText: controller.curretValue.value,
                  hint: " new password",
                  prefixIcon: Icons.local_activity,
                  suffixIcon: GestureDetector(
                    onTap: () {
                      controller.toggle();
                    },
                    child: Icon(
                      controller.curretValue.value ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 100),

              CustomButton(title: "Reset password",color: Colors.black,onTap: (){
                Get.to(ChagePassword());
              },),
            ],
          ),
        ),
      ),
    );
  }
}
