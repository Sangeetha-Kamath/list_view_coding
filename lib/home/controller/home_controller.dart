import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_view_coding/home/repository/home_repository.dart';

import '../view_model/home_view_model.dart';

class HomeScreenController extends GetxController{

  
 final repo= Get.find<HomeRepository>();

  int page = 1;
 final RxBool isLoading =false.obs;
 final RxBool isFetching =false.obs;
 int totalPage = 5;
final ScrollController homeScrollController =ScrollController();
 RxList<HomeViewModelResponse> posts = <HomeViewModelResponse>[].obs;
 bool isLastPage = false;

 @override
 void onInit(){
getPosts();
super.onInit();
 }

 Future<void> getPosts()async{
  debugPrint("loading fetching:${isLoading.value},${isFetching.value},${page},${isLastPage}");
  if(isLoading.value ||isLastPage ||isFetching.value)return;
  try{
    page == 1?isLoading.value=true:isFetching.value=true;
  final response = await repo.getPosts(page);
 if(response.isNotEmpty){
  posts.addAll(response);
  debugPrint("post length:${posts.length}");
 }
 if(page<totalPage){
  page++;
 }else{
  isLastPage=true;
 }
 
  }catch(e){
    debugPrint("something went wrong:$e");
  }finally{
    isLoading.value= false;
    isFetching.value=false;
    
  }
 }
}