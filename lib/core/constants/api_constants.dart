import 'response_codes.dart';

class ApiConstants {
  // API key
  static const String mCompanyIdDEV = 'iY738JeNFHWCJSMrjLuP';
  static const String mCompanyIdPROD = 'iY738JeNFHWCJSMrjLuP';

  // Base URL - Replace with your actual API base URL
  static const String baseUrl = 'https://api-v2.super-vip.online/api/v2';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';

  // Check-in/out endpoints
  static const String getTimesList = '/check/in/out/time/listv2';
  static const String getTime = '/check/in/out/timev2';
  static const String checkIn = '/checkin/check-in';
  static const String checkOut = '/checkin/check-out';

  // Came late endpoints
  static const String getCameLateRequests =
      '/came/late/by/employee?limit=10&page=1&frDate=&toDate=&36';
  static const String createCameLateRequest = '/came-late/create';
  static const String updateCameLateRequest = '/came-late/update';
  static const String deleteCameLateRequest = '/came-late/delete';

  // File upload
  static const String uploadFile = '/files/upload';
  static const String viewImage = '/files/view_image';
  static const String viewPdf = '/files/view_pdf';

  static const String successCode = ResponseCodes.success;
  static const String errorCode = ResponseCodes.somethingWentWrong;
  static const String unauthorizedCode = ResponseCodes.unauthorized;
  static const String forbiddenCode = ResponseCodes.noPermission;
  static const String notFoundCode = ResponseCodes.notFound;
}
