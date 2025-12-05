import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_advanced_app/app/modules/auth/bindings/auth_binding.dart';
import 'package:getx_advanced_app/app/modules/dashboard/bindings/feature_binding.dart';
import 'package:getx_advanced_app/app/modules/dashboard/views/feature_view.dart';
import 'package:getx_advanced_app/app/services/auth_service.dart';

import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/register_view.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/dashboard/views/dashboard_view.dart';
import 'app_routes.dart';

class AuthGuard extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final token = Get.find<AuthService>().token;
    if (token == null) {
      return RouteSettings(name: '/login');
    }
    return null;
  }
}

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.REGISTER,
      page: () => RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => DashboardView(),
      binding: DashboardBinding(),
      // middleware: [AuthGuard()], // optional: use AuthGuard if desired
    ),


      GetPage(
    name: AppRoutes.FEATURE,
    page: () => const FeatureView(),
    binding: FeatureBinding(),
  )
  
  ];


}
