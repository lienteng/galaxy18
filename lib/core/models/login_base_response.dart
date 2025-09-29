import '../constants/response_codes.dart';

class LoginBaseResponse<T> {
  final String resCode;
  final String? message;
  final T? data;
  final String? token;
  final String? expiresIn;
  final String? refreshToken;

  LoginBaseResponse({
    required this.resCode,
    this.message,
    this.data,
    this.token,
    this.expiresIn,
    this.refreshToken,
  });

  factory LoginBaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json) fromJsonT,
  ) {
    return LoginBaseResponse<T>(
      resCode: json['resCode'],
      message: json['message'],
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      token: json['token'],
      expiresIn: json['expiresIn'],
      refreshToken: json['refreshToken'],
    );
  }

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T value) toJsonT) {
    return {
      'resCode': resCode,
      'message': message,
      'data': data != null ? toJsonT(data as T) : null,
      'token': token,
      'expiresIn': expiresIn,
      'refreshToken': refreshToken,
    };
  }

  bool get isSuccess => ResponseCodes.isSuccess(resCode);
  bool get isAuthError => ResponseCodes.isAuthError(resCode);
}
