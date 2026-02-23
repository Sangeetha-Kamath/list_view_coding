import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controller/home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeScreenController controller =Get.find();
       return Scaffold(appBar: AppBar(title: Text("Home"),),
   
    body:Obx(
      () {
        return Column(
         
         
          children: [
             SizedBox(height:30),
             controller.isLoading.value?
             CircularProgressIndicator():
            NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if(notification.metrics.pixels == notification.metrics.maxScrollExtent && !controller.isLoading.value &&!controller.isFetching.value){

controller.getPosts();
                }
                return true;
              },
              child: Flexible(
                child: ListView.builder(
                  itemCount:controller.posts.length,
                      
                  physics:AlwaysScrollableScrollPhysics(),
                  itemBuilder: (context,index){
                    return Column(
                      children: [
                        Text(controller.posts[index].title??""),
                        SizedBox(height: 50,)
                      ],
                    );

                
                },),
              ),
            ),
          ],
        );
      }
    )
    );
  }
}