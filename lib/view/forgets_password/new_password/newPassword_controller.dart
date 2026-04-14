import 'package:get/get.dart';

class NewpasswordController extends GetxController{
  var curretValue = false.obs;

  void toggle(){
    curretValue.value = !curretValue.value;
  }
}