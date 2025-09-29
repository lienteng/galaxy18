import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/came_late_model.dart';
import '../../../core/services/api_service.dart';
import '../../../core/constants/api_constants.dart';

class CameLateController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  final RxBool isLoading = false.obs;
  final RxList<CameLateResponse> cameLateRequests = <CameLateResponse>[].obs;
  final RxString errorMessage = ''.obs;

  // Form controllers
  final reasonController = TextEditingController();
  final RxString selectedDate = ''.obs;
  final RxString selectedTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadCameLateRequests();
  }

  Future<void> loadCameLateRequests() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _apiService.get<List<CameLateResponse>>(
        ApiConstants.getCameLateRequests,
        fromJson: (json) => (json as List)
            .map((item) => CameLateResponse.fromJson(item))
            .toList(),
      );

      if (response.resCode == "200" && response.data != null) {
        cameLateRequests.value = response.data!;
      } else {
        errorMessage.value = response.message;
      }
    } catch (e) {
      errorMessage.value = 'An error occurred while loading data';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitCameLateRequest() async {
    if (!_validateForm()) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.createCameLateRequest,
        data: {
          'date': selectedDate.value,
          'time': selectedTime.value,
          'reason': reasonController.text.trim(),
        },
        fromJson: (json) => json,
      );

      if (response.resCode == 200) {
        Get.snackbar('Success', response.message);
        _clearForm();
        await loadCameLateRequests(); // Refresh the list
      } else {
        errorMessage.value = response.message;
      }
    } catch (e) {
      errorMessage.value = 'An error occurred while submitting request';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      selectedDate.value = picked.toIso8601String().split('T')[0];
    }
  }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      selectedTime.value =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    }
  }

  bool _validateForm() {
    if (selectedDate.value.isEmpty) {
      errorMessage.value = 'Please select a date';
      return false;
    }
    if (selectedTime.value.isEmpty) {
      errorMessage.value = 'Please select a time';
      return false;
    }
    if (reasonController.text.trim().isEmpty) {
      errorMessage.value = 'Please provide a reason';
      return false;
    }
    return true;
  }

  void _clearForm() {
    reasonController.clear();
    selectedDate.value = '';
    selectedTime.value = '';
  }

  String formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return 'green';
      case 'rejected':
        return 'red';
      case 'pending':
      default:
        return 'orange';
    }
  }

  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
}
