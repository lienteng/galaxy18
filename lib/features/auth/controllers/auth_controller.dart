import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/constants/storage_keys.dart';
import '../../../core/services/local_storage_service.dart';
import '../../../routes/app_routes.dart';
import '../service/auth_service.dart';
import 'dart:async';

class AuthController extends GetxController {
  final AuthFirebaseService _authService = Get.find<AuthFirebaseService>();
  final LocalStorageService _storageService = Get.find<LocalStorageService>();

  var phoneNumber = ''.obs;
  var phoneCountryCode = '+856'.obs;
  var isNewPhoneNumber = false.obs;
  var otpCode = ''.obs;
  var isLoading = false.obs;
  var canResend = false.obs;
  var countdown = 30.obs;
  var isUsingLaoTel = false.obs;
  var laoTelOtpID = ''.obs; // store LaoTel OTP ID

  final RxBool isLoggedIn = false.obs;

  Timer? _countdownTimer;
  String? _verificationId;

  final phoneController = TextEditingController();
  final countryCodeController = TextEditingController(text: '+856');

  void startCountdown() {
    canResend.value = false;
    countdown.value = 30;
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      countdown.value--;
      if (countdown.value <= 0) {
        timer.cancel();
        canResend.value = true;
      }
    });
  }

  Future<void> getOTP() async {
    if (phoneNumber.value.isEmpty) {
      Get.snackbar('Error', 'Please enter valid phone number');
      return;
    }
    if (isLoading.value) return;

    isLoading.value = true;
    final fullPhone = phoneCountryCode.value + phoneNumber.value;

    bool isExist = await _authService.checkExistPhoneNumber(fullPhone);
    isNewPhoneNumber.value = !isExist;

    if (phoneCountryCode.value == '+856') {
      isUsingLaoTel.value = true;
      final otpID = await _authService.getLaoTelOTP(fullPhone);

      if (otpID != null) {
        laoTelOtpID.value = otpID; // store it

        startCountdown();
        print('LaoTel OTP ID: $otpID for phone: $fullPhone ');
        Get.toNamed(AppRoutes.otpVerification, arguments: {'phone': fullPhone});
      }
    } else {
      isUsingLaoTel.value = false;
      await _authService.verifyWithFirebase(
        phone: fullPhone,
        onCodeSent: (verId) {
          _verificationId = verId;
          startCountdown();
        },
        onVerified: (cred) {
          Get.offAllNamed(AppRoutes.dashboard);
        },
        onFailed: (err) {
          Get.snackbar('Error', err);
        },
      );
    }

    isLoading.value = false;
  }

  // Future<void> verifyOTP(String otp) async {
  //   print('Verifying OTP: $otp');
  //   if (_verificationId != null) {
  //     try {
  //       print('Veification ID: $_verificationId, OTP: $otp');
  //       isLoading.value = true;
  //       await _authService.verifyOtp(_verificationId!, otp);
  //       print('OTP verified successfully');
  //       Get.offAllNamed(AppRoutes.dashboard);
  //     } catch (e) {
  //       Get.snackbar('Error', 'OTP verification failed');
  //     } finally {
  //       isLoading.value = false;
  //     }
  //   } else {
  //     Get.snackbar('Error', 'No verification code sent');
  //   }
  // }
  Future<void> verifyOTP(String otp) async {
    if (otp.isEmpty || otp.length < 6) {
      Get.snackbar('Error', 'Please enter a valid 6-digit OTP');
      return;
    }

    isLoading.value = true;
    try {
      if (isUsingLaoTel.value) {
        // LaoTel OTP verification
        final success = await _authService.callSignInVerifyOTP(
          companyID: ApiConstants.mCompanyIdPROD,
          otpID: laoTelOtpID.value,
          otp: otp,
        );

        print('LaoTel OTP verification response: $success');

        if (success != null && success['success'] == true) {
          await _authService.signInWithCustomToken(success['token']);
          Get.offAllNamed(AppRoutes.dashboard);
        } else {
          Get.snackbar(
            'Error',
            success?['message'] ?? 'OTP verification failed',
          );
        }
      } else {
        // Firebase OTP verification
        if (_verificationId != null) {
          await _authService.verifyOtp(_verificationId!, otp);
          print('Firebase OTP verified successfully');
          Get.offAllNamed(AppRoutes.dashboard);
        } else {
          Get.snackbar('Error', 'No verification code sent');
        }
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendOTP() async {
    if (!canResend.value) return;

    isLoading.value = true;
    try {
      final fullPhone = phoneCountryCode.value + phoneNumber.value;

      if (isUsingLaoTel.value) {
        final otpID = await _authService.getLaoTelOTP(fullPhone);
        if (otpID != null) {
          laoTelOtpID.value = otpID;
          print('Resent LaoTel OTP ID: $otpID');
          startCountdown();
        }
      } else {
        // Firebase: resend verification code
        await _authService.verifyWithFirebase(
          phone: fullPhone,
          onCodeSent: (verId) {
            _verificationId = verId;
            startCountdown();
          },
          onVerified: (cred) {
            Get.offAllNamed(AppRoutes.dashboard);
          },
          onFailed: (err) {
            Get.snackbar('Error', err);
          },
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to resend OTP');
    } finally {
      isLoading.value = false;
    }
  }

  // Future<void> resendOTP() async {
  //   if (!canResend.value) return;
  //   await getOTP();
  // }

  @override
  void onInit() {
    super.onInit();
    _loadLoginStatus();
  }

  void _loadLoginStatus() async {
    final loggedIn =
        await _storageService.getBool(StorageKeys.isLoggedIn) ?? false;
    isLoggedIn.value = loggedIn;
    if (loggedIn) {
      Get.offAllNamed(AppRoutes.dashboard);
    }
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    phoneController.dispose();
    countryCodeController.dispose();
    super.onClose();
  }
}
