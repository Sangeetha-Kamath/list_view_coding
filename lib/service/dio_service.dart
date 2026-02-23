import 'package:dio/dio.dart';
import 'package:list_view_coding/Constants/api_constant.dart';

class DioService{
  static final DioService _instance =DioService._internal();
  factory DioService()=>_instance;
  DioService._internal();
  late final Dio dio;
  void init(){
    dio = Dio(BaseOptions(baseUrl:ApiConstant.baseUrl,
    connectTimeout: const Duration(milliseconds: 30000),
    receiveTimeout: const Duration(milliseconds:30000),
    headers: {
      "content-type":"application/json",
      "Accept":"application/json"
    })

    )..interceptors.add(LogInterceptor(request: true,requestBody: true,responseBody: true,error: true));

   

  }
}