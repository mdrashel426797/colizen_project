import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Tap_var/active/ActiveBookingPage.dart';
import '../../Tap_var/massage/massage.dart';
import '../../Tap_var/profile/profile/profile.dart';


class MyBooking extends StatelessWidget {
  const MyBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
           centerTitle: true,
          title: Text(
            "My Booking Card",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          bottom: TabBar(
              indicatorSize: TabBarIndicatorSize.label,
              tabs:[
            Tab(text: "Active",),
            Tab(text: "My Booking",),
            Tab(text: "Massage",),
            Tab(text: "Profile",),
          ]),
        ),

        body: TabBarView(
          children: [
            ActiveBookingPage(),
            Massage(),
            Massage(),
            Profile(),
          ],
        ),
        
      ),
    );
  }
}
