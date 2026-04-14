import 'package:colizen/utils/AppImage/AppImage.dart';
import 'package:colizen/view/onbording_screen/onbording_model.dart';
import 'package:colizen/view/ragister/choose_role/choose_role.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnbordingController extends GetxController {

  var currentPage = 0.obs;
  var pageController = PageController();

  final List<OnbordingModel> pages = [
    OnbordingModel(
      image: AppImage.onBordOne,
      title: "send your parcels",
      subtitle: "in just a few taps",
    ),
    OnbordingModel(
      image: AppImage.onBordtwo,
      title: "Experience The Fast and ",
      subtitle: "Reliable Deliveries",
    ),
    OnbordingModel(
      image: AppImage.onBordthree,
      title: "Affordable pricing with",
      subtitle: "Real-Time Tracking",
    ),
  ];


  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Get.to(ChooseRole());
    }
  }
}
