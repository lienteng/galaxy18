import '../constants/response_codes.dart';

class BaseResponse<T> {
  final String resCode;
  final String message;
  final T? data;
  final String? perPage;
  final String? currentPage;
  final int? totalPage;
  final int? totalItem;

  BaseResponse({
    required this.resCode,
    required this.message,
    this.data,
    this.perPage,
    this.currentPage,
    this.totalPage,
    this.totalItem,
  });

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return BaseResponse<T>(
      resCode: json['resCode'] ?? '',
      message: json['message'] ?? '',
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'],
      perPage: json['per_page']?.toString(),
      currentPage: json['current_page']?.toString(),
      totalPage: json['total_page'],
      totalItem: json['total_item'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'resCode': resCode,
      'message': message,
      'data': data,
      if (perPage != null) 'per_page': perPage,
      if (currentPage != null) 'current_page': currentPage,
      if (totalPage != null) 'total_page': totalPage,
      if (totalItem != null) 'total_item': totalItem,
    };
  }

  bool get isSuccess => ResponseCodes.isSuccess(resCode);
  bool get isAuthError => ResponseCodes.isAuthError(resCode);
}
