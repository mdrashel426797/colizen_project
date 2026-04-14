import 'dart:async';
import 'package:get/get.dart';

class VerificationController extends GetxController {
  var seconds = 60.obs; // ৬০ সেকেন্ডের টাইমার
  Timer? timer;

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  void startTimer() {
    seconds.value = 60;
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds.value > 0) {
        seconds.value--;
      } else {
        t.cancel();
      }
    });
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onInit();
  }
}