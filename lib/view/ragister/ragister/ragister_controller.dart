import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;

import '../Verification _Code/Verification Code.dart';

class RagisterController extends GetxController {


  final firstnameController = TextEditingController();
  final lastameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passController = TextEditingController();


  var isRememberMe = false.obs;

  void toggleRememberMe() {
    isRememberMe.value = !isRememberMe.value;
    update();
  }
var isloading = false.obs;




  Future<void> registaino() async{
    isloading.value = true;
    const  String uri = "https://jsonplaceholder.typicode.com/posts";
    try{
      final response = await http.post(Uri.parse(uri),
        headers: {"Content-Type": "application/json; charset=UTF-8",},
        body: jsonEncode({
          "name": firstnameController.text,
          "email": emailController.text.trim(),
          "password": passController.text,
        }),
      );
      if(response.statusCode == 201 ){
        Get.snackbar('success ', "reg compleate");
        Get.to(Verification_code());
        print(response.body);
      }else{
        Get.snackbar("Error", "Registration Failed!");
      }



    }catch(e){
      Get.snackbar("Error", "server error 501");
    }finally{
      isloading.value = false;
    }
  }
}