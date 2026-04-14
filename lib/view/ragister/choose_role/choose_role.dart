import 'package:colizen/view/ragister/choose_role/choose_role.controller.dart';
import 'package:colizen/view/splash-screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

import '../ragister/ragister.dart';

class ChooseRole extends StatelessWidget {
  const ChooseRole({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChooseRolecontroller());
    return Scaffold(
      appBar: AppBar(),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Choose Your Role",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10,),
            Text(
              "You have to choose a role to continue.",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 20,),


            Obx(()=>
              Column(

                children: [
                  GestureDetector(
                    onTap: (){
                      controller.selectRole();
                      Get.to(Ragister());
                    },
                    child: Container(
                      height: 70,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                          color: controller.isTraveler.value  ? Colors.black : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        border: BoxBorder.all(color: controller.isTraveler.value ? Colors.black : Colors.grey,width: 2)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.manage_accounts_rounded,color: controller.isTraveler.value ? Colors.white : Colors.black,size: 20,),
                                SizedBox(width: 10,),
                                Text("i am travelar",style: TextStyle(color: controller.isTraveler.value ? Colors.white : Colors.black),),
                              ],
                            ),
                            Icon(Icons.arrow_circle_up_rounded,color: controller.isTraveler.value ? Colors.white : Colors.grey,size: 25,),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),

                  GestureDetector(
                    onTap: (){
                      controller.selectRole();
                    },
                    child: Container(
                      height: 70,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                          color: !controller.isTraveler.value ? Colors.black : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: BoxBorder.all(color: !controller.isTraveler.value ? Colors.black : Colors.grey,width: 2)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.manage_accounts_rounded,color: !controller.isTraveler.value ? Colors.white : Colors.black,size: 20,),
                                SizedBox(width: 10,),
                                Text("i am travelar",style: TextStyle(color:  !controller.isTraveler.value ? Colors.white : Colors.black),),
                              ],
                            ),
                            Icon(Icons.arrow_circle_up_rounded,color: !controller.isTraveler.value ? Colors.white : Colors.grey,size: 25,),
                          ],
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            )


          ],
        ),
      ),
    );
  }
}
