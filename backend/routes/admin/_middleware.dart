import 'package:backend/utils/jwt_utils.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// Middleware for /admin/* routes.
/// Verifies JWT token and ensures the user has the 'admin' role.
Handler middleware(Handler handler) {
  return (context) async {
    final authHeader = context.request.headers['Authorization'];

    if (authHeader == null || !authHeader.startsWith('Bearer ')) {
      return ApiResponse.unauthorized(message: 'Missing or invalid token');
    }

    final token = authHeader.substring(7);
    final payload = JwtUtils.verifyToken(token);

    if (payload == null) {
      return ApiResponse.unauthorized(message: 'Token expired or invalid');
    }

    final role = payload['role'] as String?;
    if (role != 'admin') {
      return ApiResponse.forbidden(
        message: 'Access denied. Admin role required',
      );
    }

    return handler.use(provider<Map<String, dynamic>>((_) => payload))(context);
  };
}
