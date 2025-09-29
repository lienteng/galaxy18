// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/constants/storage_keys.dart';
// import '../../../core/services/local_storage_service.dart';
// import '../../../routes/app_routes.dart';
// import '../service/auth_service.dart';

// class AuthController extends GetxController {
//   final LocalStorageService _storageService = Get.find<LocalStorageService>();
//   final AuthFirebaseService _auth = Get.find<AuthFirebaseService>();

//   final RxBool isLoading = false.obs;
//   final RxBool isPasswordVisible = false.obs;
//   final RxBool isLoggedIn = false.obs;
//   final RxString errorMessage = ''.obs;

//   var isNewPhoneNumber = false.obs;
//   var otpID = ''.obs;
//   var isUsingLaoTel = false.obs;
//   var phoneNumber = ''.obs;
//   var phoneCountryCode = '+856'.obs;
//   var firstName = ''.obs;
//   var lastName = ''.obs;

//   // Controllers for TextFields
//   final phoneController = TextEditingController();
//   final countryCodeController = TextEditingController(text: '+856');
//   final firstNameController = TextEditingController();
//   final lastNameController = TextEditingController();

//   // Validate phone number
//   bool get isPhoneValid =>
//       phoneNumber.value.isNotEmpty && phoneNumber.value.length >= 8;

//   // Check if phone exists

//   void removeFirstZero() {
//     if (phoneNumber.value.startsWith('0')) {
//       phoneNumber.value = phoneNumber.value.substring(1);
//     }
//   }

//   Future<bool> checkExistPhoneNumber() async {
//     removeFirstZero();

//     final res = await _auth.callCheckExistPhoneNumber(
//       phoneCountryCode.value + phoneNumber.value,
//     );

//     // return res['success'] && res['data']['existingPhone'];
//     return res['success'];
//   }

//   Future<void> getOTP() async {
//     removeFirstZero();
//     final fullPhone = '${phoneCountryCode.value}${phoneNumber.value}';
//     if (phoneNumber.value.isEmpty) {
//       Get.snackbar('Error', 'Please enter valid phone number');
//       return;
//     }
//     if (isLoading.value) return;

//     final isExist = await checkExistPhoneNumber();
//     if (!isExist && !isNewPhoneNumber.value) {
//       isNewPhoneNumber.value = true;
//       return;
//     }

//     if (phoneCountryCode.value == '+856') {
//       print('Using LaoTel OTP service');
//       await getLaoTelOTP(fullPhone);
//     } else {
//       print('Using Google OTP service');
//       await getGoogleOTP(fullPhone);
//     }
//   }

//   Future<void> getGoogleOTP(String fullPhone) async {
//     isUsingLaoTel.value = false;
//     await _auth.verifyPhoneNumber(fullPhone);
//   }

//   Future<void> getLaoTelOTP(String fullPhone) async {
//     isUsingLaoTel.value = true;
//     final res = await _auth.callSignInGetOTP(fullPhone);
//     if (res['success']) {
//       otpID.value = res['data']['otpID'];
//       Get.toNamed('/otp');
//     } else {
//       Get.snackbar('cant_sign_in', res['message']);
//     }
//   }

//   @override
//   void onInit() {
//     super.onInit();
//     _loadLoginStatus();
//   }

//   void _loadLoginStatus() async {
//     final loggedIn =
//         await _storageService.getBool(StorageKeys.isLoggedIn) ?? false;
//     isLoggedIn.value = loggedIn;
//     if (loggedIn) {
//       Get.offAllNamed(AppRoutes.dashboard);
//     }
//   }
// }
