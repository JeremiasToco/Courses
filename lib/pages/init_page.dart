import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:test/pages/login_page.dart';
import 'package:test/routes/app_routes.dart';

class InitPage extends StatelessWidget {
  const InitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      getPages: AppRoutes.routes,
    );
  }
}
