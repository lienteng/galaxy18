import 'dart:io';
import 'package:flutter/material.dart';
import 'package:galaxy18/core/constants/images.dart';
import 'package:galaxy18/core/services/custom_background_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/rendering.dart';
import 'dart:ui' as ui;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final CustomBackgroundController controller = Get.put(
      CustomBackgroundController(),
    );

    return Scaffold(
      // body: Obx(
      //   () => controller.isLoading.value
      //       ? const Center(child: CircularProgressIndicator())
      //       : Container(
      //           width: controller.width.value,
      //           height: controller.height.value,
      //           decoration: controller.decoration,
      //         ),
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Example: Customize background
          controller.setBackgroundAsset(homeBackground);
          controller.setBackgroundOpacity(0.8);
          // controller.setFallbackColor(Colors.blue);
        },
        child: const Icon(Icons.edit),
      ),
    );
  }
}

// Safe Area Insets
double getTopSafeAreaInset() {
  return Get.mediaQuery.padding.top;
}

double getLeftSafeAreaInset() {
  return Get.mediaQuery.padding.left;
}

double getRightSafeAreaInset() {
  return Get.mediaQuery.padding.right;
}

double getBottomSafeAreaInset() {
  return Get.mediaQuery.padding.bottom;
}

double getW() {
  return Get.width;
}

double getH() {
  return Get.height;
}

double getScreenPaddingTop() {
  return Platform.isAndroid ? getTopSafeAreaInset() : 0;
}

double getNavigationBarHeight() {
  if (Platform.isAndroid) {
    return getBottomSafeAreaInset();
  } else if (Platform.isIOS) {
    return 44.0 + getTopSafeAreaInset();
  }
  return 0;
}

// Price Formatting
String p(num n) {
  final val = (n * 100).round() / 100;
  final parts = val.toStringAsFixed(2).split('.');
  final integerPart = parts[0].replaceAllMapped(
    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
    (match) => '${match[1]},',
  );
  return parts[1] == '00' ? integerPart : '$integerPart.${parts[1]}';
}

int stringToInt(String s) {
  if (double.tryParse(s) != null) {
    return int.parse(s.replaceAll(',', ''));
  }
  return 0;
}

// Show Last 4 Digits
String showLast4(String input) {
  final length = input.length;
  return length > 4 ? 'X' * (length - 4) + input.substring(length - 4) : input;
}

// Capture View as Image
Future<ui.Image> getImage(GlobalKey key) async {
  try {
    final boundary =
        key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) {
      throw Exception('No render object found');
    }
    final image = await boundary.toImage(
      pixelRatio: ui.window.devicePixelRatio,
    );
    return image;
  } catch (e) {
    throw Exception('Failed to capture view: $e');
  }
}
