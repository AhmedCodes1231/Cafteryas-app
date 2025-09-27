
import 'package:caf_app/api/api_service.dart';
import 'package:caf_app/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تسجيل ApiService أولاً
  final _ = await Get.putAsync(() => ApiService().init());

  // بعد تسجيل ApiService، سجل AuthController
  Get.put(AuthController());

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'POS Management',
      initialRoute: Routes.login,
      getPages: AppPages.pages,
    );
  }
}
/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'api/api_service.dart';
import 'controllers/auth_controller.dart';
import 'screens/control_screen.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تسجيل ApiService وتشغيل init()
  final _ = await Get.putAsync(() => ApiService().init());
  // تسجيل AuthController
  Get.put(AuthController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'CAF App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/home', page: () => ControlScreen()),
      ],
    );
  }
}
*/