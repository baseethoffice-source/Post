import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DioClient {
  static const String _baseUrl = 'http://10.0.2.2:5000/api';
  static const int _connectTimeout = 30000;
  static const int _receiveTimeout = 30000;

  late Dio _dio;
  late SharedPreferences _prefs;

  DioClient() {
    _dio = Dio();
    _initializeClient();
  }

  Dio get dio => _dio;

  void _initializeClient() async {
    _prefs = await SharedPreferences.getInstance();

    _dio.options = BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: Duration(milliseconds: _connectTimeout),
      receiveTimeout: Duration(milliseconds: _receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    // Add interceptors
    _dio.interceptors.addAll([
      _tokenInterceptor(),
      _loggingInterceptor(),
      _errorInterceptor(),
    ]);
  }

  Interceptor _tokenInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = _prefs.getString('auth_token');
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
          print('🔐 TOKEN: Added token to request: ${token.substring(0, 20)}...');
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          print('🔄 TOKEN: 401 received, token might be expired');

          await _prefs.remove('auth_token');
        }
        handler.next(error);
      },
    );
  }

  Interceptor _loggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        print('🚀 REQUEST[${options.method}] => PATH: ${options.path}');
        print('🚀 REQUEST DATA: ${options.data}');
        print('🚀 REQUEST HEADERS: ${options.headers}');
        handler.next(options);
      },
      onResponse: (response, handler) {
        print('✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
        print('✅ RESPONSE DATA: ${response.data}');
        handler.next(response);
      },
      onError: (error, handler) {
        print('❌ ERROR[${error.response?.statusCode}] => PATH: ${error.requestOptions.path}');
        print('❌ ERROR DATA: ${error.response?.data}');
        print('❌ ERROR MESSAGE: ${error.message}');
        handler.next(error);
      },
    );
  }

  Interceptor _errorInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) {
        String errorMessage = 'Unknown error occurred';

        if (error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.receiveTimeout) {
          errorMessage = 'Connection timeout. Please try again.';
        } else if (error.type == DioExceptionType.connectionError) {
          errorMessage = 'No internet connection. Please check your network.';
        } else if (error.response != null) {
          switch (error.response!.statusCode) {
            case 400:
              errorMessage = error.response!.data['message'] ?? 'Bad request';
              break;
            case 401:
              errorMessage = 'Unauthorized access. Please login again.';
              break;
            case 403:
              errorMessage = 'Access forbidden';
              break;
            case 404:
              errorMessage = 'Resource not found';
              break;
            case 500:
              errorMessage = 'Internal server error. Please try again later.';
              break;
            default:
              errorMessage = error.response!.data['message'] ?? 'Server error occurred';
          }
        }

        final customError = DioException(
          requestOptions: error.requestOptions,
          response: error.response,
          type: error.type,
          error: errorMessage,
          message: errorMessage,
        );

        handler.next(customError);
      },
    );
  }

  Future<void> saveToken(String token) async {
    await _prefs.setString('auth_token', token);
    print('🔐 TOKEN: Saved new token');
  }

  Future<void> clearToken() async {
    await _prefs.remove('auth_token');
    print('🔐 TOKEN: Cleared token');
  }

  String? getToken() {
    return _prefs.getString('auth_token');
  }
}