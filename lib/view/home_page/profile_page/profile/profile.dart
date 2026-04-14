import 'package:colizen/view/Tap_var/profile/profile/profile_controller.dart';
import 'package:colizen/view/home_page/profile_page/profile/profile_controller.dart';
import 'package:colizen/widgets/costomtext_fromfilet/custom_text_fromfilet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/custom_text/custom_text.dart';
import '../edit_profile/edit_profile.dart';

class NabProfile extends StatelessWidget {
  const NabProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileControllerr());
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: InkWell(
                onTap: (){
                  Get.to(EditProfile());

                },
                child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
              ),


            ),
            SizedBox(height: 10),
            Center(
              child: CustomText(text: "Md Rashel", color: Colors.black),
            ),
            Center(
              child: CustomText(
                text: "rashelcox426797@gmail.com",
                color: Colors.black,
              ),
            ),

            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10.5),
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "sender mode", color: Colors.black),
                  Obx(
                    () => Switch(
                      activeTrackColor: Colors.green.shade200,
                      value: controller.currentIndex.value,
                      onChanged: (value) {
                        controller.toggle();
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.profileList.length,
                itemBuilder: (context, index) {
                  final data = controller.profileList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Column(
                      children: [
                        Row(children: [Icon(data['icon'],size: 30,),
                        SizedBox(width: 10,),
                          Text(data['title'],style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),
                        ]),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
