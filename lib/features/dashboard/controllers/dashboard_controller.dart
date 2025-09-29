import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/local_storage_service.dart';
import '../../../routes/app_routes.dart';

class DashboardController extends GetxController {
  final LocalStorageService _storageService = Get.find<LocalStorageService>();

  final RxString userName = ''.obs;
  final RxString userEmail = ''.obs;
  final RxBool isLoading = false.obs;

  // Properties for floating button position
  final RxDouble buttonPositionX = 20.0.obs;
  final RxDouble buttonPositionY = 100.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
    loadButtonPosition();
  }

  Future<void> loadUserData() async {
    isLoading.value = true;
    try {
      // Load user data from storage
      final userData = await _storageService.getUserData();
      if (userData != null) {
        userName.value = userData['name'] ?? 'John Doe';
        userEmail.value = userData['email'] ?? 'john@example.com';
      }
    } catch (e) {
      print('Error loading user data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadButtonPosition() async {
    try {
      final x = await _storageService.getDouble('button_position_x');
      final y = await _storageService.getDouble('button_position_y');
      if (x != null && y != null) {
        // Ensure loaded position is within bounds
        updateButtonPosition(x, y);
      }
    } catch (e) {
      print('Error loading button position: $e');
    }
  }

  void updateButtonPosition(double x, double y) {
    final screenWidth = Get.width;
    final screenHeight = Get.height;
    const buttonSize = 50.0; // Match your updated button size

    // Account for safe area and app bar
    final safeAreaTop = Get.mediaQuery.padding.top;
    final appBarHeight =
        AppBar().preferredSize.height; // ~56.0 for standard app bar
    final safeAreaBottom = Get.mediaQuery.padding.bottom;

    // Clamp position to keep button fully visible
    double newX = x.clamp(0, screenWidth - buttonSize);
    double newY = y.clamp(
      safeAreaTop +
          appBarHeight +
          10, // Add padding to avoid overlapping app bar
      screenHeight -
          buttonSize -
          safeAreaBottom -
          10, // Ensure button stays above bottom edge
    );

    buttonPositionX.value = newX;
    buttonPositionY.value = newY;

    // Save the new position
    _storageService.saveDouble('button_position_x', buttonPositionX.value);
    _storageService.saveDouble('button_position_y', buttonPositionY.value);
  }

  void navigateToCheckin() {
    Get.toNamed(AppRoutes.checkin);
  }

  void navigateToCameLate() {
    Get.toNamed(AppRoutes.cameLate);
  }

  Future<void> logout() async {
    await _storageService.clearAll();
    Get.offAllNamed(AppRoutes.login);
  }

  void refreshData() {
    loadUserData();
  }
}
