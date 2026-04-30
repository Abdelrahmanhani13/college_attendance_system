import 'dart:io';
import 'package:dart_frog/dart_frog.dart';

/// Utility class for building consistent JSON API responses.
class ApiResponse {
  /// Returns a success response with data.
  static Response success({
    required dynamic data,
    String message = 'Success',
    int statusCode = HttpStatus.ok,
  }) {
    return Response.json(
      statusCode: statusCode,
      body: {
        'success': true,
        'message': message,
        'data': data,
      },
    );
  }

  /// Returns an error response.
  static Response error({
    required String message,
    int statusCode = HttpStatus.badRequest,
  }) {
    return Response.json(
      statusCode: statusCode,
      body: {
        'success': false,
        'message': message,
        'data': null,
      },
    );
  }

  /// Returns a 401 Unauthorized response.
  static Response unauthorized({String message = 'Unauthorized'}) {
    return error(message: message, statusCode: HttpStatus.unauthorized);
  }

  /// Returns a 403 Forbidden response.
  static Response forbidden({String message = 'Forbidden'}) {
    return error(message: message, statusCode: HttpStatus.forbidden);
  }

  /// Returns a 404 Not Found response.
  static Response notFound({String message = 'Not found'}) {
    return error(message: message, statusCode: HttpStatus.notFound);
  }

  /// Returns a 405 Method Not Allowed response.
  static Response methodNotAllowed() {
    return error(
      message: 'Method not allowed',
      statusCode: HttpStatus.methodNotAllowed,
    );
  }

  /// Returns a 500 Internal Server Error response.
  static Response serverError({String message = 'Internal server error'}) {
    return error(
      message: message,
      statusCode: HttpStatus.internalServerError,
    );
  }
}
