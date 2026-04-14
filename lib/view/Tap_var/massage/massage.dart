import 'package:colizen/view/Tap_var/massage/massage.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Massage extends StatelessWidget {
  const Massage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MassageController());
    return Scaffold(
      body: Obx(()=> ListView.builder(
        itemCount:controller.bookingList.length,
        itemBuilder: (context, index) {
          final data = controller.bookingList[index];
          return Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                    color: Colors.black12, blurRadius: 5)
              ],
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [


                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: Text(data.status),
                    ),
                    Text("ID: ${data.id}"),
                  ],
                ),

                SizedBox(height: 10),

                // 🔹 Progress Line
                Row(
                  children: [
                    Icon(Icons.circle, size: 10),
                    Expanded(child: Divider()),
                    Icon(Icons.circle, size: 10),
                    Expanded(child: Divider()),
                    Icon(Icons.circle, size: 10),
                  ],
                ),

                SizedBox(height: 10),

                // 🔹 Location
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(data.date,
                            style: TextStyle(
                                color: Colors.grey)),
                        Text(data.from,
                            style: TextStyle(
                                fontWeight:
                                FontWeight.bold)),
                      ],
                    ),
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.end,
                      children: [
                        Text(data.date,
                            style: TextStyle(
                                color: Colors.grey)),
                        Text(data.to,
                            style: TextStyle(
                                fontWeight:
                                FontWeight.bold)),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 15),

                // 🔹 Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style:OutlinedButton.styleFrom(
                          backgroundColor: Colors.red
                        ) ,
                        onPressed: () {},
                        child: Text("View Details",style: TextStyle(color:Colors.black),),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: SizedBox())
                    // Expanded(
                    //   child: ElevatedButton(
                    //     style:
                    //     ElevatedButton.styleFrom(
                    //       backgroundColor: Colors.black,
                    //     ),
                    //     onPressed: () {},
                    //     child: Text("Accept Delivery"),
                    //   ),
                    // ),
                  ],
                )
              ],
            ),
          );
      },))
    );
  }
}
