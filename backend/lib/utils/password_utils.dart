import 'dart:convert';
import 'package:crypto/crypto.dart';

/// Utility class for password hashing and verification.
class PasswordUtils {
  /// Salt added to passwords before hashing for extra security.
  static const String _salt = 'college_att_salt_2024';

  /// Hashes a plain-text password using SHA-256 with salt.
  static String hashPassword(String password) {
    final bytes = utf8.encode('$_salt$password');
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Verifies a plain-text password against a hashed password.
  static bool verifyPassword(String password, String hashedPassword) {
    return hashPassword(password) == hashedPassword;
  }
}
