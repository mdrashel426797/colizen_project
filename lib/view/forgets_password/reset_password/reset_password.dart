import 'package:colizen/utils/text_style/text_style.dart';
import 'package:colizen/view/forgets_password/varification_code/varification_code.dart';
import 'package:colizen/widgets/costomtext_fromfilet/custom_text_fromfilet.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextStyle.titletwo(
              title: "Reset password",
              subtitle:
                  "Enter your email, we will send a \n verificationcode to your email;sj",
            ),
            SizedBox(height: 30,),
            CustomTextField(prefixIcon: Icons.messenger,hint: "rashelcox@gmail.com",),
            SizedBox(height: 60,),
            CustomButton(title: "Sent Otp",color: Colors.black,onTap: (){
              Get.to(VarificationCode());
            },),
          ],
        ),
      ),
    );
  }
}
