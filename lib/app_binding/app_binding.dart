import 'package:galaxy18/core/services/api_service.dart';
import 'package:galaxy18/core/services/custom_background_controller.dart';
import 'package:galaxy18/core/services/local_storage_service.dart';
import 'package:galaxy18/core/theme/app_theme.dart';
import 'package:galaxy18/core/theme/theme_controller.dart';

import 'package:galaxy18/features/auth/service/auth_service.dart';
import 'package:get/get.dart';

import '../core/constants/custom_font_config.dart';
import '../features/auth/bindings/auth_binding.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // // Core services
    // Get.put<ThemeController>(
    //   ThemeController(
    //     initialTheme: AppTheme.getTheme(
    //       isDark: false, // หรือ true ถ้าต้องการเริ่มด้วย dark theme
    //       themeColor: AppThemeColor.amber,
    //       fontFamily: CustomFontConfig.defaultFontFamily,
    //     ),
    //   ),
    // );

    Get.lazyPut<LocalStorageService>(() => LocalStorageService());
    Get.lazyPut<ApiService>(() => ApiService());
    Get.lazyPut<CustomBackgroundController>(() => CustomBackgroundController());

    // Firebase service
    Get.lazyPut<AuthFirebaseService>(() => AuthFirebaseService());

    // Auth binding

    AuthBinding().dependencies();
  }
}
