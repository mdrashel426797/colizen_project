import 'package:colizen/widgets/costomtext_fromfilet/custom_text_fromfilet.dart';
import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:colizen/widgets/custom_text/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../faq/faq.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notify Me"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: "Email",color: Colors.black,),
              SizedBox(height: 10),
              CustomTextField(hint:"enter your email",),
              SizedBox(height: 10),
              CustomText(text: "From (Route preference)",color: Colors.black,),
              SizedBox(height: 10),
              CustomTextField(hint:"enter your location",),
              SizedBox(height: 10),
              CustomText(text: "From (Route preference)",color: Colors.black,),
              SizedBox(height: 10),
              CustomTextField(hint:"enter your location",),
              SizedBox(height: 250,),
              CustomButton(title: "Save",color: Colors.black,onTap: (){
                Get.to(Faq());
              },),

            ],
          ),
        ),
      ),
    );
  }
}
