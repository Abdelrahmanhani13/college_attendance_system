import 'package:dio/dio.dart';

/// Extracts a user-friendly error message from a Dio exception.
String getErrorMessage(dynamic error) {
  if (error is DioException) {
    // Try to get the backend's error message first
    final data = error.response?.data;
    if (data is Map<String, dynamic> && data.containsKey('message')) {
      return data['message'] as String;
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Server took too long to respond.';
      case DioExceptionType.connectionError:
        return 'Cannot connect to server. Check your connection.';
      case DioExceptionType.badResponse:
        return 'Server error: ${error.response?.statusCode}';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
  return error.toString();
}
