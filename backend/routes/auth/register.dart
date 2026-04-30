import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/auth_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// POST /auth/register
/// Body: { "name": "...", "email": "...", "password": "...", "role": "student" }
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final body = await context.request.json() as Map<String, dynamic>;

    // Validate required fields
    final name = body['name'] as String?;
    final email = body['email'] as String?;
    final password = body['password'] as String?;
    final role = body['role'] as String?;

    if (name == null || name.isEmpty) {
      return ApiResponse.error(message: 'Name is required');
    }
    if (email == null || email.isEmpty) {
      return ApiResponse.error(message: 'Email is required');
    }
    if (password == null || password.length < 6) {
      return ApiResponse.error(
        message: 'Password is required and must be at least 6 characters',
      );
    }
    if (role == null || role.isEmpty) {
      return ApiResponse.error(message: 'Role is required');
    }

    final mongo = context.read<MongoConnection>();
    final authService = AuthService(mongo);

    final result = await authService.register(
      name: name,
      email: email,
      password: password,
      role: role,
    );

    return ApiResponse.success(
      data: result,
      message: 'Registration successful',
      statusCode: 201,
    );
  } on FormatException {
    return ApiResponse.error(message: 'Invalid JSON body');
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.error(message: msg);
  }
}
