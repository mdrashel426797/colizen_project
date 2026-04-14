import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'get_api_controller.dart';

class GetApi extends StatelessWidget {
  const GetApi({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GetApiController());

    return Scaffold(
      appBar: AppBar(title: const Text("API Data")),
      body: Obx(() {
        
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return ListView.builder(
          itemCount: controller.userList.length,
          itemBuilder: (context, index) {
            final user = controller.userList[index];
            return ListTile(
              
              title: Text(controller.userList[index].name.toString()),
              subtitle: Text(controller.userList[index].name.toString()),
             // subtitle: Text(controller.userList[index].email.toString()),
              leading: Text(user.email ?? "No Email Found"),
            );
          },
        );
      }),
    );
  }
}