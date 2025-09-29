import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:galaxy18/core/constants/images.dart';

class CustomBackgroundController extends GetxController
    with WidgetsBindingObserver {
  final RxString backgroundAsset = RxString(homeBackground);
  final RxMap<String, dynamic> style = RxMap<String, dynamic>({});
  final RxDouble backgroundOpacity = RxDouble(1.0);
  final RxString fallbackColor = RxString('#4F8BDA');
  final RxBool isLoading = RxBool(false);
  final RxDouble width = 0.0.obs;
  final RxDouble height = 0.0.obs;
  final Rx<BoxDecoration> decoration = Rx<BoxDecoration>(BoxDecoration());

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    updateStyle(Get.context!);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    updateStyle(Get.context!);
  }

  void setBackgroundAsset(String newAssetPath) {
    backgroundAsset.value = newAssetPath;
    updateStyle(Get.context!);
  }

  void setBackgroundOpacity(double opacity) {
    backgroundOpacity.value = opacity.clamp(0.0, 1.0);
    updateStyle(Get.context!);
  }

  void setFallbackColor(String color) {
    fallbackColor.value = color;
    updateStyle(Get.context!);
  }

  void updateStyle(BuildContext context) {
    final size = MediaQuery.of(context).size;

    width.value = size.width;
    height.value = size.height;
    decoration.value = BoxDecoration(
      color: Color(int.parse(fallbackColor.value.replaceAll('#', '0xFF'))),
      image: backgroundAsset.value.isNotEmpty
          ? DecorationImage(
              image: AssetImage(backgroundAsset.value),
              fit: BoxFit.cover,
              opacity: backgroundOpacity.value,
              onError: (exception, stackTrace) {
                debugPrint('Failed to load background image: $exception');
              },
            )
          : null,
    );

    style.value = {
      'width': size.width,
      'height': size.height,
      'decoration': decoration.value,
    };
  }
}
