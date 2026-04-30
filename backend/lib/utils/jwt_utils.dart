import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

/// Utility class for JWT token generation and verification.
class JwtUtils {
  /// Secret key used to sign/verify tokens.
  /// In production, load from environment variables.
  static const String _secretKey = 'college_attendance_secret_2024';

  /// Token expiration duration (24 hours).
  static const Duration _expiration = Duration(hours: 24);

  /// Generates a JWT token for a given user.
  static String generateToken({
    required String userId,
    required String email,
    required String role,
  }) {
    final jwt = JWT(
      {
        'user_id': userId,
        'email': email,
        'role': role,
      },
    );

    return jwt.sign(
      SecretKey(_secretKey),
      expiresIn: _expiration,
    );
  }

  /// Verifies and decodes a JWT token.
  /// Returns the payload map if valid, null otherwise.
  static Map<String, dynamic>? verifyToken(String token) {
    try {
      final jwt = JWT.verify(token, SecretKey(_secretKey));
      return jwt.payload as Map<String, dynamic>;
    } on JWTExpiredException {
      print('⚠️ Token expired');
      return null;
    } on JWTException catch (e) {
      print('⚠️ Token invalid: ${e.message}');
      return null;
    }
  }
}
