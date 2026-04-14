import 'package:colizen/view/ragister/Verification%20_Code/Verification%20Code.dart';
import 'package:colizen/view/ragister/ragister/ragister_controller.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

import '../../../widgets/costomtext_fromfilet/custom_text_fromfilet.dart';
import '../../login/login.dart';

class Ragister extends StatelessWidget {
  const Ragister({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RagisterController());
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create Your Account",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "Create Your Account",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 16),

              CustomTextField(
                controller: controller.firstnameController,
                hint: "First Name",
                prefixIcon: Icons.manage_accounts_rounded,
              ),
              SizedBox(height: 10),

              CustomTextField(
                controller: controller.lastameController,
                hint: "last Name",
                prefixIcon: Icons.manage_accounts_rounded,
              ),
              SizedBox(height: 10),

              CustomTextField(
                  controller: controller.emailController,
                  hint: "Email", prefixIcon: Icons.email),
              SizedBox(height: 10),

              CustomTextField(
                  controller: controller.phoneController,
                  hint: "phone", prefixIcon: Icons.phone),
              SizedBox(height: 10),

              CustomTextField(
                controller: controller.passController,
                hint: "Confrime password",
                prefixIcon: Icons.local_activity,
                suffixIcon: Icon(Icons.visibility),
              ),
              SizedBox(height: 10),

              Obx(
                () => Row(
                  //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Checkbox(
                      activeColor: Colors.green,
                      value: controller.isRememberMe.value,
                      onChanged: (value) {
                        controller.toggleRememberMe();
                      },
                    ),
                    Text(
                      "I agree to the Terms ",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              //
              //
              // CustomButton(
              //   onTap: () {
              //     Get.to(Verification_code());
              //   },
              //   height: 62,
              //   color: Colors.black,
              //   title: "Next",
              // ),



              Obx(() => CustomButton(
                onTap: controller.isloading.value
                    ? null
                    : () => controller.registaino(),
                height: 62,
                color: controller.isloading.value ? Colors.grey : Colors.black,
                title: controller.isloading.value ? "Loading..." : "Next",
              )),



              SizedBox(height: 20),
              Center(
                child: Text(
                  "OR Ragister with",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 15),

              CustomButton(
                height: 62,
                color: Colors.white,
                title: "Continue with Google",
                textColor: Colors.black,
              ),

              SizedBox(height: 20),

              Center(
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 16, color: Colors.black),
                    children: [
                      const TextSpan(text: "Don't have an account? "),
                      TextSpan(
                        text: "Sing in",
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.to(Login());
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
