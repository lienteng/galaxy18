import 'package:get/get.dart';
import '../controllers/came_late_controller.dart';

class CameLateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CameLateController>(() => CameLateController());
  }
}
