import 'package:get/get.dart';
import 'package:list_view_coding/home/controller/home_controller.dart';

import '../../repository/home_repository.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>HomeRepository());
   Get.lazyPut(() => HomeScreenController(),);
  }
  
}