import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../view/Tap_var/profile/profile/profile.dart';
import '../../view/home_page/my_booking/my_booking.dart';
import '../../view/home_page/profile_page/profile/profile.dart';
import 'nab_bar_controller.dart';

class NabBar extends StatelessWidget {
  const NabBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NabBarController());
    final List<Widget>pages =[
      Center(child: Text("home")),
      MyBooking(),
      Center(child: Text("massage")),
      NabProfile(),
    ];
    return Scaffold(
      body: Obx(()=> pages [controller.selectedIndex.value]),

       // body: Obx(() => pages[controller.selectedIndex.value]),

      bottomNavigationBar: Obx(()=>
         BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
            onTap: controller.changeIndex,
            selectedItemColor: Colors.black,
            unselectedItemColor: Colors.black.withOpacity(.4),
            type: BottomNavigationBarType.fixed,
            items: [
          BottomNavigationBarItem(icon: Icon(Icons.call),label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.manage_accounts_rounded),label: "my booking"),
          BottomNavigationBarItem(icon: Icon(Icons.face),label: "massage"),
          BottomNavigationBarItem(icon: Icon(Icons.graphic_eq_sharp),label: "profile"),
        ]),
      ),
    );

  }
}





