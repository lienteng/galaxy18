import 'package:get/get.dart';
import '../models/checkin_model.dart';
import '../../../core/services/api_service.dart';
import '../../../core/constants/api_constants.dart';

class CheckinController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();

  final RxBool isLoading = false.obs;
  final RxList<CheckInOutTime> checkinTimes = <CheckInOutTime>[].obs;
  final RxString errorMessage = ''.obs;
  final RxBool isCheckedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCheckinTimes();
  }

  Future<void> loadCheckinTimes() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _apiService.get<CheckInOutTime>(
        ApiConstants.getTime,
        fromJson: (json) => CheckInOutTime.fromJson(json),
      );

      if (response.resCode == 200 && response.data != null) {
        checkinTimes.value = [response.data!];

        _updateCheckinStatus();
      } else {
        errorMessage.value =
            response.message ?? 'Failed to load check-in times';
      }
    } catch (e) {
      errorMessage.value = 'An error occurred while loading data';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkIn() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.checkIn,
        data: {
          'timestamp': DateTime.now().toIso8601String(),
          'location': 'Office', // You can add location tracking here
        },
        fromJson: (json) => json,
      );

      if (response.resCode == 200) {
        Get.snackbar('Success', response.message ?? 'Checked in successfully');
        await loadCheckinTimes(); // Refresh the list
      } else {
        errorMessage.value = response.message ?? 'Check-in failed';
      }
    } catch (e) {
      errorMessage.value = 'An error occurred during check-in';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkOut() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _apiService.post<Map<String, dynamic>>(
        ApiConstants.checkOut,
        data: {'timestamp': DateTime.now().toIso8601String()},
        fromJson: (json) => json,
      );

      if (response.resCode == 200) {
        Get.snackbar('Success', response.message ?? 'Checked out successfully');
        await loadCheckinTimes(); // Refresh the list
      } else {
        errorMessage.value = response.message ?? 'Check-out failed';
      }
    } catch (e) {
      errorMessage.value = 'An error occurred during check-out';
    } finally {
      isLoading.value = false;
    }
  }

  void _updateCheckinStatus() {
    if (checkinTimes.isNotEmpty) {
      final today = DateTime.now();
      final todayCheckins = checkinTimes.where((checkin) {
        final checkinDate = DateTime.parse(checkin.frTime);
        return checkinDate.year == today.year &&
            checkinDate.month == today.month &&
            checkinDate.day == today.day;
      }).toList();

      if (todayCheckins.isNotEmpty) {
        final lastCheckin = todayCheckins.last;
        isCheckedIn.value = lastCheckin.frTime != null;
      }
    }
  }

  String formatTime(String? timeString) {
    if (timeString == null) return 'Not set';
    try {
      final time = DateTime.parse(timeString);
      return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return timeString;
    }
  }

  String formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }
}
