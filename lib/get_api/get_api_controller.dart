import 'dart:convert';
import 'dart:math';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'model.dart';

class GetApiController extends GetxController {
  var isLoading = false.obs;
  var userList = <UserModel>[].obs;
  @override
  void onInit(){
    super.onInit();
    fetchUser();
  }

  Future<void> fetchUser() async {
    try {
      var isLoading = true;
      var response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/users"),
      );

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        userList.value = data.map((e) => UserModel.fromJson(e)).toList();
      }
    } catch (e) {
      print(e);
    } finally {
      var isLoading = false;
    }
  }
}
