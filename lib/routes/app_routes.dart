import 'package:get/route_manager.dart';
import 'package:test/pages/add_course_page.dart';
import 'package:test/pages/create_page.dart';
import 'package:test/pages/home_page.dart';

import '../pages/login_page.dart';

class AppRoutes {
  static List<GetPage> routes = [
    GetPage(name: "/", page: () => LoginPage()),
    GetPage(name: "/create", page: () => CreatePage()),
    GetPage(name: "/home", page: () => HomePage()),
    GetPage(name: "/course", page: () => AddCoursePage()),
  ];
}
