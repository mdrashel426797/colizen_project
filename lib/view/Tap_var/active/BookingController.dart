import 'package:get/get.dart';

import 'BookingModel.dart';

class BookingController extends GetxController {

  var bookingList = <BookingModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    bookingList.value = [
      BookingModel(
        status: "Out For Delivery",
        id: "STYW6514VT",
        from: "South Dakota",
        to: "New Jersey",
        date: "Jan 10, 2025",
      ),
      BookingModel(
        status: "Transit",
        id: "STYW6514VT",
        from: "South Dakota",
        to: "New Jersey",
        date: "Jan 10, 2025",
      ),

      BookingModel(
        status: "Transit",
        id: "STYW6514VT",
        from: "South Dakota",
        to: "New Jersey",
        date: "Jan 10, 2025",
      ),

      BookingModel(
        status: "Transit",
        id: "STYW6514VT",
        from: "South Dakota",
        to: "New Jersey",
        date: "Jan 10, 2025",
      ),

    ];
  }
}