import 'package:saga_wirehouse/modules/auth/login_screen.dart';
import 'package:get/get.dart';

import '../modules/wirehouse-material/home/home_screen.dart';

part 'app_routes.dart';

class AppPages {
  // static const intial = Routes.splash;

  static final routes = [
    GetPage(name: Routes.splash, page: () => LoginScreen()),
    GetPage(name: Routes.home, page: () => HomeScreenWH()),
  ];
}
