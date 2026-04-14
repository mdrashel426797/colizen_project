import 'package:colizen/widgets/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/nab_bar/nab_bar.dart';
import '../widgets/chamra_image.dart';

class SetupProfile extends StatelessWidget {
  const SetupProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "set up your profile ",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Choose document type",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  ChamraImage(title: 'id', icon: Icons.eighteen_mp),
                  ChamraImage(title: 'id', icon: Icons.manage_accounts_rounded),
                  ChamraImage(title: 'id', icon: Icons.face),
                ],
              ),
              SizedBox(height: 10),
          
          
              Center(child: Icon(Icons.cabin_outlined, size: 50)),
              Center(
                child: Text(
                  "Set up your profile ",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Center(
                child: Text(
                  "Upload the front side of your docuement ",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w100),
                ),
              ),
              Center(
                child: Text(
                  "Supports: JPG, PNG, PDF",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w100),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white70,
                    ),
                    onPressed: () {},
                    child: Text("Take photo by camera"),
                  ),
          
                  ElevatedButton(onPressed: () {}, child: Text("Take photo")),
                ],
              ),
          
          
          SizedBox(height: 30,),
          
          
              // CARD 02
          
              Center(child: Icon(Icons.cabin_outlined, size: 50)),
              Center(
                child: Text(
                  "Set up your profile ",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Center(
                child: Text(
                  "Upload the front side of your docuement ",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w100),
                ),
              ),
              Center(
                child: Text(
                  "Supports: JPG, PNG, PDF",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w100),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white70,
                    ),
                    onPressed: () {},
                    child: Text("Take photo by camera"),
                  ),
          
                  ElevatedButton(onPressed: () {}, child: Text("Take photo")),
                ],
              ),
          
          
          SizedBox(height: 25,),
              CustomButton(title: "continue",color: Colors.black,onTap: (){
                Get.defaultDialog(
                  title: "",
                  content:Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                    child: Column(
                      children: [
                        Center(child: Icon(Icons.manage_accounts_rounded,size: 80,)),
                        Center(child: Text('File Upload Successfully')),
                        SizedBox(height: 30,),
                        Center(child: Text('Wait for admin approval to logln \n your account')),
                        SizedBox(height: 20,),
                        CustomButton(title: "Done",color: Colors.black,onTap: (){
                          Get.to(NabBar());
                        },),

                      ],
                    ),
                  )
                );
              },)
          
          
            ],
          ),
        ),
      ),
    );
  }
}
