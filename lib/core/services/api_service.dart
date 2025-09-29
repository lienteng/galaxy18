import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import '../models/base_response.dart';
import '../constants/api_constants.dart';
import '../models/login_base_response.dart';
import 'local_storage_service.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  late Dio _dio;
  final Logger _logger = Logger();
  final LocalStorageService _storage = LocalStorageService();

  void initialize() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add auth token if available
          final token = await _storage.getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          _logger.d('REQUEST: ${options.method} ${options.path}');
          _logger.d('HEADERS: ${options.headers}');
          _logger.d('DATA: ${options.data}');

          handler.next(options);
        },
        onResponse: (response, handler) {
          _logger.d(
            'RESPONSE: ${response.statusCode} ${response.requestOptions.path}',
          );
          _logger.d('DATA: ${response.data}');
          handler.next(response);
        },
        onError: (error, handler) {
          _logger.e('ERROR: ${error.message}');
          _logger.e('RESPONSE: ${error.response?.data}');
          handler.next(error);
        },
      ),
    );
  }

  // Generic GET method
  Future<BaseResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      return BaseResponse<T>.fromJson(response.data, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return BaseResponse<T>(
        resCode: '9999',
        message: 'Unexpected error: ${e.toString()}',
      );
    }
  }

  // Generic POST Login method
  Future<LoginBaseResponse<T>> postAuth<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      return LoginBaseResponse<T>.fromJson(
        response.data,
        fromJson ?? (json) => json as T,
      );
    } on DioException catch (e) {
      return _loginHandleError<T>(e);
    } catch (e) {
      return LoginBaseResponse<T>(
        resCode: '9999',
        message: 'Unexpected error: ${e.toString()}',
      );
    }
  }

  // Generic POST method
  Future<BaseResponse<T>> post<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      return BaseResponse<T>.fromJson(response.data, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return BaseResponse<T>(
        resCode: '9999',
        message: 'Unexpected error: ${e.toString()}',
      );
    }
  }

  // Generic PUT method
  Future<BaseResponse<T>> put<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      return BaseResponse<T>.fromJson(response.data, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return BaseResponse<T>(
        resCode: '9999',
        message: 'Unexpected error: ${e.toString()}',
      );
    }
  }

  // Generic DELETE method
  Future<BaseResponse<T>> delete<T>(
    String endpoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );

      return BaseResponse<T>.fromJson(response.data, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return BaseResponse<T>(
        resCode: '9999',
        message: 'Unexpected error: ${e.toString()}',
      );
    }
  }

  // Upload file method
  Future<BaseResponse<T>> uploadFile<T>(
    String endpoint,
    String filePath, {
    Map<String, dynamic>? additionalData,
    T Function(dynamic)? fromJson,
    String fieldName = 'file',
  }) async {
    try {
      FormData formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(filePath),
        if (additionalData != null) ...additionalData,
      });

      final response = await _dio.post(endpoint, data: formData);

      return BaseResponse<T>.fromJson(response.data, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    } catch (e) {
      return BaseResponse<T>(
        resCode: '9999',
        message: 'Unexpected error: ${e.toString()}',
      );
    }
  }

  BaseResponse<T> _handleError<T>(DioException error) {
    String message = 'Network error occurred';
    String code = '9999';

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Connection timeout';
        code = '9998';
        break;
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        if (responseData is Map<String, dynamic>) {
          message = responseData['message'] ?? 'Server error';
          code = responseData['resCode'] ?? statusCode.toString();
        } else {
          message = 'Server error (${statusCode})';
          code = statusCode.toString();
        }
        break;
      case DioExceptionType.cancel:
        message = 'Request cancelled';
        code = '9997';
        break;
      case DioExceptionType.unknown:
        message = 'Network connection failed';
        code = '9996';
        break;
      default:
        message = error.message ?? 'Unknown error';
        break;
    }

    return BaseResponse<T>(resCode: code, message: message);
  }

  LoginBaseResponse<T> _loginHandleError<T>(DioException error) {
    String message = 'Network error occurred';
    String code = '9999';

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Connection timeout';
        code = '9998';
        break;
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        if (responseData is Map<String, dynamic>) {
          message = responseData['message'] ?? 'Server error';
          code = responseData['resCode'] ?? statusCode.toString();
        } else {
          message = 'Server error ($statusCode)';
          code = statusCode.toString();
        }
        break;
      case DioExceptionType.cancel:
        message = 'Request cancelled';
        code = '9997';
        break;
      case DioExceptionType.unknown:
        message = 'Network connection failed';
        code = '9996';
        break;
      default:
        message = error.message ?? 'Unknown error';
        break;
    }

    return LoginBaseResponse<T>(resCode: code, message: message);
  }
}
