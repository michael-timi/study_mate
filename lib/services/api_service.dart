import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:get/get.dart' as getx;
import 'package:firebase_auth/firebase_auth.dart';

class ApiService {
  final Dio _dio = Dio();
  final _auth = FirebaseAuth.instance;

  ApiService() {
    // Base URL for Firebase REST API
    _dio.options.baseUrl = 'https://your-firebase-project-id.firebaseio.com';

    // Add interceptors for logging and error handling
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Add Firebase ID token to headers for authenticated requests
        if (_auth.currentUser != null) {
          final idToken = await _auth.currentUser!.getIdToken();
          options.headers['Authorization'] = 'Bearer $idToken';
        }
        // Log request details
        log('Request: ${options.method} ${options.path}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        // Log response details
        log('Response: ${response.statusCode} ${response.data}');
        return handler.next(response);
      },
      onError: (DioException error, handler) {
        // Handle errors globally
        _handleError(error);
        return handler.next(error);
      },
    ));
  }

  // Handle errors based on status code
  void _handleError(DioException error) {
    String errorMessage = 'An error occurred. Please try again.';
    if (error.response != null) {
      switch (error.response!.statusCode) {
        case 400:
          errorMessage = 'Bad request. Please check your input.';
          break;
        case 401:
          errorMessage = 'Unauthorized. Please log in again.';
          break;
        case 403:
          errorMessage = 'Forbidden. You do not have access to this resource.';
          break;
        case 404:
          errorMessage = 'Resource not found.';
          break;
        case 500:
          errorMessage = 'Server error. Please try again later.';
          break;
        default:
          errorMessage = 'Something went wrong. Please try again.';
      }
    } else if (error.type == DioExceptionType.connectionTimeout) {
      errorMessage =
          'Connection timeout. Please check your internet connection.';
    } else if (error.type == DioExceptionType.unknown) {
      errorMessage = 'No internet connection. Please check your network.';
    }

    // Show error message to the user
    getx.Get.snackbar('Error', errorMessage);
  }

  // GET request
  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // POST request
  Future<Response> post(String path, {dynamic data}) async {
    try {
      return await _dio.post(path, data: data);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // PUT request
  Future<Response> put(String path, {dynamic data}) async {
    try {
      return await _dio.put(path, data: data);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  // DELETE request
  Future<Response> delete(String path) async {
    try {
      return await _dio.delete(path);
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }
}
