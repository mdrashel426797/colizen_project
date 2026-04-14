import 'package:colizen/widgets/costomtext_fromfilet/custom_text_fromfilet.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:colizen/widgets/custom_text/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../notification/notification.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18,vertical: 70),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Positioned(
                      left: 75,
                      top: 50,
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: BoxBorder.all(color: Colors.black, width: 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30,),
              CustomText(text: "Full Name",color: Colors.black,),
              SizedBox(height: 5,),
              CustomTextField(prefixIcon: Icons.person,hint: "Robert Cary",),
              SizedBox(height: 10,),
              CustomText(text: "Mobil number",color: Colors.black,),
              SizedBox(height: 5,),
              CustomTextField(prefixIcon: Icons.mobile_friendly,hint: "4141880",),
              SizedBox(height: 10,),
              CustomText(text: "Old Password",color: Colors.black,),
              SizedBox(height: 5,),
              CustomTextField(prefixIcon: Icons.lock,hint: "Old Password",suffixIcon: Icon(Icons.visibility),),
              SizedBox(height: 10,),
              CustomText(text: "New Password",color: Colors.black,),
              SizedBox(height: 5,),
              CustomTextField(prefixIcon: Icons.lock,hint: "New Password",suffixIcon: Icon(Icons.visibility),),
              SizedBox(height: 60,),

              CustomButton(title: "save",color: Colors.black,onTap: (){
                Get.to(NotificationPage());
              },),
          
          
            ],
          ),
        ),
      ),
    );
  }
}
