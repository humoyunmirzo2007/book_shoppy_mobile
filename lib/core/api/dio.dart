import 'package:book_shoppy/core/hive/boxes/access_token.dart';
import 'package:book_shoppy/features/auth/cubit/auth_cubit.dart';
import 'package:dio/dio.dart';

class HTTPService {
  final Dio _dio = Dio();
  final AuthCubit authCubit;

  HTTPService(this.authCubit) {
    _dio.options.baseUrl = 'https://api-dev.weldon-trade.uz/api';

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = AccessToken.get();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          final method = response.requestOptions.method;

          if (['POST', 'PUT', 'PATCH', 'DELETE'].contains(method)) {
            final message = response.data['message'];
            if (message != null && message.isNotEmpty) {
              // _notifier.showSuccess(message);
            }
          }

          return handler.next(response);
        },
        onError: (DioException e, handler) {
          String userMessage = 'Something went wrong';

          if (e.response != null && e.response?.data != null) {
            final backendError = e.response?.data['errorMessage'];
            if (backendError != null && backendError.isNotEmpty) {
              userMessage = backendError;
            }
          }

          // _notifier.showError(userMessage);

          if (e.response?.statusCode == 401) {
            authCubit.logout();
          }

          return handler.next(e);
        },
      ),
    );
  }

  Future<dynamic> get(String endpoint) async {
    final response = await _dio.get(endpoint);
    return response.data;
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final response = await _dio.post(endpoint, data: data);
    return response.data;
  }

  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final response = await _dio.put(endpoint, data: data);
    return response.data;
  }

  Future<dynamic> delete(String endpoint) async {
    final response = await _dio.delete(endpoint);
    return response.data;
  }
}
