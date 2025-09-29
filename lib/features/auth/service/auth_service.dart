import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:cloud_functions/cloud_functions.dart';

class AuthFirebaseService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  /// ✅ Initialize service (optional)
  Future<AuthFirebaseService> init() async {
    return this;
  }

  /// Check if phone number exists
  Future<bool> checkExistPhoneNumber(String phoneNumber) async {
    try {
      final callable = _functions.httpsCallable('callCheckExistingPhone');
      final res = await callable.call({'phoneNumber': phoneNumber});
      final data = res.data;
      return data['success'] && data['data']['existingPhone'];
    } catch (e) {
      print('checkExistPhoneNumber error: $e');
      return false;
    }
  }

  /// Request OTP via LaoTel service
  Future<String?> getLaoTelOTP(String mobileNo) async {
    try {
      final callable = _functions.httpsCallable('callSignInGetOTP');
      final res = await callable.call({'mobileNo': mobileNo});
      return res.data['data']['otpID'];
    } catch (e) {
      print('getLaoTelOTP error: $e');
      return null;
    }
  }

  /// Firebase OTP
  Future<void> verifyWithFirebase({
    required String phone,
    required Function(String verificationId) onCodeSent,
    required Function(UserCredential cred) onVerified,
    required Function(String error) onFailed,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (cred) async {
        final userCred = await _auth.signInWithCredential(cred);
        onVerified(userCred);
      },
      verificationFailed: (e) => onFailed(e.message ?? "OTP failed"),
      codeSent: (id, _) => onCodeSent(id),
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  /// Verify OTP code for Firebase
  Future<UserCredential> verifyOtp(
    String verificationId,
    String smsCode,
  ) async {
    final cred = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    return await _auth.signInWithCredential(cred);
  }

  /// Verify LaoTel OTP via cloud function
  Future<bool> verifyLaoTelOTP({
    required String mobileNo,
    required String otpID,
    required String otpCode,
  }) async {
    try {
      final callable = _functions.httpsCallable('callVerifyLaoTelOTP');
      final res = await callable.call({
        'mobileNo': mobileNo,
        'otpID': otpID,
        'otpCode': otpCode,
      });
      return res.data['success'] ?? false;
    } catch (e) {
      print('verifyLaoTelOTP error: $e');
      return false;
    }
  }

  /// Call cloud function to verify OTP (Vue callSignInVerifyOTP logic)
  Future<Map<String, dynamic>?> callSignInVerifyOTP({
    required String companyID,
    required String otpID,
    required String otp,
  }) async {
    try {
      // Lazy initialize the callable
      final callable = _functions.httpsCallable('callSignInVerifyOTP');

      final data = {'companyID': companyID, 'otpID': otpID, 'otp': otp};

      final result = await callable.call(data);

      print('callSignInVerifyOTP result: ${result.data}');

      return Map<String, dynamic>.from(result.data);
    } on FirebaseFunctionsException catch (e) {
      print('callSignInVerifyOTP FirebaseFunctionsException: $e');
      Get.snackbar('Error', e.message ?? 'Failed to verify OTP');
      return null;
    } catch (e) {
      print('callSignInVerifyOTP error: $e');
      Get.snackbar('Error', e.toString());
      return null;
    }
  }

  /// Sign in with custom token
  Future<UserCredential?> signInWithCustomToken(String customToken) async {
    try {
      final userCred = await _auth.signInWithCustomToken(customToken);
      print('Custom token sign-in successful: ${userCred.user?.uid}');
      return userCred;
    } on FirebaseAuthException catch (e) {
      print('signInWithCustomToken error: $e');
      Get.snackbar('Error', e.message ?? 'Failed to sign in with custom token');
      return null;
    } catch (e) {
      print('signInWithCustomToken unexpected error: $e');
      Get.snackbar('Error', e.toString());
      return null;
    }
  }

  /// Simple sign out
  Future<void> logout() async {
    await _auth.signOut();
  }
}
