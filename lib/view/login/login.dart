import 'package:colizen/utils/text_style/text_style.dart';
import 'package:colizen/view/login/login_controller.dart';
import 'package:colizen/widgets/costomtext_fromfilet/custom_text_fromfilet.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../forgets_password/reset_password/reset_password.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextStyle.titleOne(),
              SizedBox(height: 18,),
              CustomTextField(hint: 'Email',prefixIcon: Icons.email,controller: controller.emailController,),
              SizedBox(height: 18,),
          
              Obx(() => Column(
                children: [
                  CustomTextField(
                    controller: controller.passController,
                    hint: 'password',
                   obscureText: !controller.isTap.value,
                    prefixIcon: Icons.local_activity,
                    suffixIcon: GestureDetector(
                      onTap: () {
                        controller.istgole();
                      },
                      child: Icon(
                        controller.isTap.value ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                  ),
          
                  const SizedBox(height: 18),
                ],
              )),
              Align(
                  alignment: Alignment.centerRight,
                  child: Text("Forget password",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
          
              SizedBox(height: 22,),
          
              CustomButton(title: 'sign in ', color: Colors.black, onTap: () {

                Get.defaultDialog(
                  title: "",
                  content: Column(
                    children: [
                      Icon(Icons.manage_accounts_rounded,size: 100,color: Colors.red,),
                      SizedBox(height: 10,),
                      Text("Account  verified \n  Successfully",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black),),
                      SizedBox(height: 10,),

                      const SpinKitFadingCircle(
                        color: Colors.black,
                        size: 60.60,
                      ),
                    ],
                  ),

                );
              },),



          
          
              SizedBox(height: 22,),
          
              Align(
                  alignment: Alignment.center,
                  child: Text("or login with",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),)),
              SizedBox(height: 22,),
              CustomButton(title: "continuw with google",textColor: Colors.black,),
              SizedBox(height: 35,),
          
              Center(
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                    children: [
                      const TextSpan(text: "Don't have an account? "),
                      TextSpan(
                        text: "Register",
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
          
          
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
          
          
                            Get.to(ResetPassword());
                          },
          
          
                      ),
                    ],
                  ),
                ),
              )
          
            ],
          ),
        ),
      ),
    );
  }
}
