import 'package:get/get.dart';
import '../core/middleware/auth_middleware.dart';
import '../features/auth/views/otp_verification.dart';
import '../features/auth/views/signIn_with_phone_screen.dart';
import '../features/auth/bindings/auth_binding.dart';
import '../features/dashboard/views/dashboard_screen.dart';
import '../features/dashboard/bindings/dashboard_binding.dart';
import '../features/checkin/views/checkin_screen.dart';
import '../features/checkin/bindings/checkin_binding.dart';
import '../features/came_late/views/came_late_screen.dart';
import '../features/came_late/bindings/came_late_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.initial,
      page: () => SignInWithPhoneScreen(),
      binding: AuthBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.otpVerification,
      page: () => OtpVerificationScreen(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardScreen(),
      binding: DashboardBinding(),
      middlewares: [AuthMiddleware()],
      transition: Transition.fade,
      transitionDuration: Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoutes.checkin,
      page: () => CheckinScreen(),
      binding: CheckinBinding(),
    ),
    GetPage(
      name: AppRoutes.cameLate,
      page: () => CameLateScreen(),
      binding: CameLateBinding(),
    ),
  ];
}
