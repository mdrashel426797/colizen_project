import 'package:colizen/utils/text_style/text_style.dart';
import 'package:colizen/view/profile/setup_profile/setup_profile.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChagePassword extends StatelessWidget {
  const ChagePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Icon(
                Icons.manage_accounts_rounded,
                size: 150,
                color: Colors.red,
              ),
            ),

            SizedBox(height: 20),
            Center(
              child: Text(
                "Password chage",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                " Password changed succesfully, \n you can login again with new password  ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w200),
              ),
            ),
            SizedBox(height: 30,),
            CustomButton(title: "log in",color: Colors.black,onTap: (){
              Get.to(SetupProfile());
            },)
          ],
        ),
      ),
    );
  }
}
