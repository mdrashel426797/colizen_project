import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_pinput/custom_pinput.dart';
import 'VarificationCode_controller.dart';

class Verification_code extends StatelessWidget {
  const Verification_code({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerificationController());
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Verification Code",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              const Text(
                "Enter the verification code that we have sent to your email",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),
              Center(child: CustomPinput()),
              const SizedBox(height: 100),
          
              CustomButton(title: 'Continue', color: Colors.black, onTap: () {

                Get.defaultDialog(
                  title: "",
                  content: Column(
                    children: [
                      Icon(Icons.manage_accounts_rounded,size: 100,color: Colors.red,),
                      SizedBox(height: 10,),
                      Text("Account  verified \n  Successfully",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.black),),
                      SizedBox(height: 10,),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {},
                        child: const Text("Done  "),
                      )
                    ],
                  ),
               
                );
              },),
          
          
              const SizedBox(height: 20),
              Obx(
                () => Center(
                  child: Column(
                    children: [
                      Text(
                        controller.seconds.value > 0
                            ? "Resend code in 00:${controller.seconds.value.toString().padLeft(2, '0')}"
                            : "Didn't receive the code?",
                        style: const TextStyle(fontSize: 14, color: Colors.black),
                      ),
                      const SizedBox(height: 10),
                      if (controller.seconds.value == 0)
                        TextButton(
                          onPressed: () {
                            controller.startTimer();
                            print("Resend Code Clicked!");
                          },
                          child: const Text(
                            "Resend New Code",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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
