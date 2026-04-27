import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:getx_practice/Views/Pages/home/homepae.dart';

class AppRoutes {
  static const home = '/home';
  // static const first = '/first';
  //static const map = '/map';

  static final routes = [
    GetPage(name: home, page: () => Homepae()),
    //   GetPage(name: map, page: () => map()),

    // GetPage(name: home, page: () => Homepae())
  ];
}
