import 'package:colizen/get_api/get_api_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileControllerr extends GetApiController{
  var currentIndex = false.obs;
  void toggle(){
    currentIndex.value = !currentIndex.value;
  }

 List<Map> profileList = [
   {
     'icon' : Icons.manage_accounts_sharp,
     "title" : 'Edit Profile'
   },
   {
     'icon' : Icons.notification_add_sharp,
     "title" : "notify me",
   },
   {
     'icon' : Icons.lock,
     "title" : 'privacy policy'
   },

   {
     'icon' : Icons.question_mark,
     "title" : 'FAQ'
   },

   {
     'icon' : Icons.logout,
     "title" : 'LogOut'
   },

  ];

}