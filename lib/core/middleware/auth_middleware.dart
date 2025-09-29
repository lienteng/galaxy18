import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../features/auth/controllers/auth_controller.dart';
import '../../routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? priority = 0;

  @override
  RouteSettings? redirect(String? route) {
    final authController = Get.find<AuthController>();

    if (!authController.isLoggedIn.value && route != AppRoutes.login) {
      return const RouteSettings(name: AppRoutes.login);
    }

    if (authController.isLoggedIn.value && route == AppRoutes.login) {
      return const RouteSettings(name: AppRoutes.dashboard);
    }

    return null;
  }
}
