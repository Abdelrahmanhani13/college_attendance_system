import 'dart:io';
import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/auth_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// POST /auth/login
/// Body: { "email": "...", "password": "..." }
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final body = await context.request.json() as Map<String, dynamic>;

    // Validate required fields
    final email = body['email'] as String?;
    final password = body['password'] as String?;

    if (email == null || email.isEmpty) {
      return ApiResponse.error(message: 'Email is required');
    }
    if (password == null || password.isEmpty) {
      return ApiResponse.error(message: 'Password is required');
    }

    final mongo = context.read<MongoConnection>();
    final authService = AuthService(mongo);

    final result = await authService.login(
      email: email,
      password: password,
    );

    return ApiResponse.success(
      data: result,
      message: 'Login successful',
    );
  } on FormatException {
    return ApiResponse.error(message: 'Invalid JSON body');
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.error(
      message: msg,
      statusCode: HttpStatus.unauthorized,
    );
  }
}
