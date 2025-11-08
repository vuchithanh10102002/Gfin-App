import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gfin/app/routes.dart';
import 'package:gfin/views/category_views/category_info_views.dart';

import '../controllers/app_controllers/controller_bindings.dart';
import '../utils/colorApp.dart';
import '../views/login_views/splash/splash_screen.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: ControllerBindings(),
      title: 'GFinance App',
      theme: ThemeData(
        fontFamily: 'Be Vietnam',
        useMaterial3: true,
        unselectedWidgetColor: ColorApp.borderColor,
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: ColorApp.main,
        ),
      ),
      unknownRoute: GetPage(
          name: '/notfound',
          page: () => SplashScreen()), // Neu khong tim thay tuyen duong nao hop le no se chay vao day
      initialRoute: Routes.splashScreen,
      getPages: Routes.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}