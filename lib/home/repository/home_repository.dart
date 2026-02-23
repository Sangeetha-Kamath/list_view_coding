import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:list_view_coding/Constants/api_constant.dart';

import '../../service/dio_service.dart';
import '../view_model/home_view_model.dart';

class HomeRepository {
  Future<List<HomeViewModelResponse>> getPosts(int page)async{
    late final Response response;
    try{
    response = await DioService().dio.get(ApiConstant.getPosts,queryParameters: {"_limit":10,
    "_start":(page-1)*10

    });
    if(response.statusCode == 200){
   
      return response.data.map<HomeViewModelResponse>((e)=>HomeViewModelResponse.fromJson(e)).toList();
      
    }
    else{
      return [];
    }
  }on DioException catch(e){
    debugPrint("exception from dio:${Exception(e)}");   
    throw Exception(e); 
  }
  catch(e){
    debugPrint("exception:$e");
    throw Exception(e);
    
  }
 
}
}