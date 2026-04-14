import 'package:colizen/get_api/get_api_controller.dart';
import 'package:colizen/view/Tap_var/active/BookingModel.dart';
import 'package:get/get.dart';

class MassageController extends GetApiController{
  var bookingList = <BookingModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData(){
    bookingList.value = [
      BookingModel(
          status: "Transit",
          id: "STYW6514BT",
          from: "south dokata",
          to: "new jersey",
          date: "jun 10,2025"),
      BookingModel(
          status: "Transit",
          id: "STYW6514BT",
          from: "south dokata",
          to: "new jersey",
          date: "jun 10,2025"),
      BookingModel(
          status: "Transit",
          id: "STYW6514BT",
          from: "south dokata",
          to: "new jersey",
          date: "jun 10,2025"),
    ];
  }
}