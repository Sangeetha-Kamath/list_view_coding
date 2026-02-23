import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'home/controller/binding/home_binding.dart';
import 'home/home_screen.dart';

// class AppRoutes {
//   static const String homeScreen = '/home';
//  static List<GetPage> pages=[
//     GetPage(name: homeScreen, page:() => HomeScreen(),binding: HomeBinding())
//   ];

// }


//go_router example
class AppRoutes{
  static const String homeScreen="/homeScreen";
  static final GoRouter pages = GoRouter(
    initialLocation: "/homeScreen",
    routes: [
        GoRoute(path: '/homeScreen',
        builder: (context,state){
          HomeBinding().dependencies();
          return HomeScreen();
        }
        )
    ]

  );
}