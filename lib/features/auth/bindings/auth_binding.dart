import 'package:get/get.dart';
import '../../../core/services/local_storage_service.dart';
import '../../../core/services/api_service.dart';
import '../service/auth_service.dart';
import '../controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LocalStorageService>(() => LocalStorageService());
    Get.lazyPut<ApiService>(() => ApiService());
    Get.lazyPut<AuthFirebaseService>(() => AuthFirebaseService());
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
