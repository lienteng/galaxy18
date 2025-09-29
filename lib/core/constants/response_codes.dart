class ResponseCodes {
  // Response status codes
  static const String success = '0000';
  static const String unauthorized = '0001';
  static const String badRequest = '0002';
  static const String serviceUnavailable = '0003';
  static const String notFound = '0004';
  static const String internalServerError = '0005';
  static const String tokenExpired = '0006';
  static const String invalidCredentials = '0007';
  static const String validationFailed = '0008';
  static const String refreshTokenExpired = '0009';
  static const String noFileUploaded = '0010';
  static const String somethingWentWrong = '0020';
  static const String noPermission = '0030';
  static const String userNotActive = '0040';
  static const String loginDuplicated = '0042';
  static const String locationNotAllowed = '0050';

  // Response messages
  static const String msgSuccess = 'Success';
  static const String msgUnauthorized = 'Unauthorized';
  static const String msgBadRequest = 'Bad Request';
  static const String msgServiceUnavailable = 'Service Unavailable';
  static const String msgNotFound = 'Not Found';
  static const String msgInternalServerError = 'Internal Server Error';
  static const String msgTokenExpired = 'Token Expired';
  static const String msgInvalidCredentials = 'Invalid Credentials';
  static const String msgValidationFailed = 'Validation Failed';
  static const String msgRefreshTokenExpired = 'Refresh Token Expired';
  static const String msgNoFileUploaded = 'No File Uploaded';
  static const String msgSomethingWentWrong = 'Something Went Wrong';
  static const String msgNoPermission = 'No Permission';
  static const String msgUserNotActive = 'User not active';
  static const String msgLoginDuplicated = 'Login duplicated device';
  static const String msgLocationNotAllowed = 'Location not allowed';

  // Helper method to get message by code
  static String getMessageByCode(String code) {
    switch (code) {
      case success:
        return msgSuccess;
      case unauthorized:
        return msgUnauthorized;
      case badRequest:
        return msgBadRequest;
      case serviceUnavailable:
        return msgServiceUnavailable;
      case notFound:
        return msgNotFound;
      case internalServerError:
        return msgInternalServerError;
      case tokenExpired:
        return msgTokenExpired;
      case invalidCredentials:
        return msgInvalidCredentials;
      case validationFailed:
        return msgValidationFailed;
      case refreshTokenExpired:
        return msgRefreshTokenExpired;
      case noFileUploaded:
        return msgNoFileUploaded;
      case somethingWentWrong:
        return msgSomethingWentWrong;
      case noPermission:
        return msgNoPermission;
      case userNotActive:
        return msgUserNotActive;
      case loginDuplicated:
        return msgLoginDuplicated;
      case locationNotAllowed:
        return msgLocationNotAllowed;
      default:
        return 'Unknown error';
    }
  }

  // Helper method to check if code indicates success
  static bool isSuccess(String code) => code == success;

  // Helper method to check if code indicates authentication error
  static bool isAuthError(String code) {
    return code == unauthorized ||
        code == tokenExpired ||
        code == invalidCredentials ||
        code == refreshTokenExpired;
  }
}
