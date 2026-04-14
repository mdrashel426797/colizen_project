import 'package:get/get.dart';

class ChooseRolecontroller extends GetxController {
  var isTraveler = true.obs;

  void selectRole() {
    isTraveler.value = !isTraveler.value;
    update();
  }
}