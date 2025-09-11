import 'package:dio/dio.dart';

import '../constants/constants.dart';
import '../service/auth_service.dart';

class ApiClient {
  final Dio _dio;
  final String? token;

  ApiClient({this.token})
    : _dio = Dio(
        BaseOptions(
          baseUrl: Constants.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          validateStatus: (status) {
            return status != null && status < 500;
          },
        ),
      ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (token != null) {
            options.headers["Authorization"] = "Bearer $token";
          }
          options.queryParameters.addAll({"lang": "uz"});
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (e.response?.statusCode == 401) {
            final message = e.response?.data["message"] ?? "";
            if (message.contains("Unauthenticated.") || message.isNotEmpty) {
              AuthService.redirectToLogin();
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
  }) async {
    final response = await _dio.post(
      endpoint,
      data: body,
      queryParameters: queryParams,
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
  }) async {
    final response = await _dio.get(endpoint, queryParameters: queryParams);
    return _handleResponse(response);
  }

  Map<String, dynamic> _handleResponse(Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data is Map<String, dynamic>
          ? response.data
          : {"data": response.data};
    } else if (response.statusCode == 404) {
      throw Exception("404 Not Found");
    } else if (response.statusCode == 422 || response.statusCode == 429) {
      final message = (response.data is Map && response.data["message"] != null)
          ? response.data["message"].toString()
          : "Xatolik yuz berdi";
      throw Exception(message);
    } else {
      throw Exception("Error: ${response.data}");
    }
  }
}
