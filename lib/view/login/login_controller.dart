import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart'as http;

class LoginController  extends GetxController{
  final emailController = TextEditingController();
  final passController = TextEditingController();
  RxBool isTap = false.obs;
 void istgole(){
    isTap.value = !isTap.value;
  }
var islooding = true.obs;
  Future<void>login()async{
    islooding.value = false;
   final String uri = "https://reqres.in/api/login";
   try{

     var response = await http.post(Uri.parse(uri),
     headers: {"Content-Type": "Application/json"},
       body: jsonEncode({
         "email": emailController.text.trim(), //
         "password": passController.text,
       })
     );

   if(response.statusCode == 200){
Get.snackbar("success", "login success");
   }else{
     Get.snackbar("field", "login field");
   }

   }catch(e){
     Get.snackbar('error', "server error");
   }finally{
     islooding.value= false;
   }
  }




}

