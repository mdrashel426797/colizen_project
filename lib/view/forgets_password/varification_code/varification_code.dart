import 'package:colizen/utils/text_style/text_style.dart';
import 'package:colizen/view/forgets_password/new_password/new_password.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_pinput/custom_pinput.dart';

class VarificationCode extends StatelessWidget {
  const VarificationCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: Column(
          children: [
            AppTextStyle.titletwo(title: "Varification code", subtitle: " Enter the verification code that \n we have sent to your email"),
            SizedBox(height: 40,),
            Center(child: CustomPinput()),

            Spacer(),

            CustomButton(title: "Continue",color: Colors.black,onTap: (){
              Get.to(NewPassword());
            },),
            SizedBox(height: 40,),

          ],
        ),
      ),
    );
  }
}
