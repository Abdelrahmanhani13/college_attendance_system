import 'package:college_attendance_app/core/api/api_constants.dart';
import 'package:college_attendance_app/core/api/api_service.dart';
import 'package:college_attendance_app/core/utils/token_storage.dart';
import 'package:college_attendance_app/features/auth/data/models/user_model.dart';

/// Repository handling all auth-related API calls.
class AuthRepo {
  final ApiService _api = ApiService.instance;

  /// Logs in a user and persists the token + user data.
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _api.post(
      ApiConstants.login,
      data: {'email': email, 'password': password},
    );

    final body = response.data as Map<String, dynamic>;
    final data = body['data'] as Map<String, dynamic>;

    // Persist token and user
    await TokenStorage.saveToken(data['token'] as String);
    await TokenStorage.saveUser(data['user'] as Map<String, dynamic>);

    return UserModel.fromJson(data['user'] as Map<String, dynamic>);
  }

  /// Registers a new user and persists the token + user data.
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final response = await _api.post(
      ApiConstants.register,
      data: {
        'name': name,
        'email': email,
        'password': password,
        'role': role,
      },
    );

    final body = response.data as Map<String, dynamic>;
    final data = body['data'] as Map<String, dynamic>;

    await TokenStorage.saveToken(data['token'] as String);
    await TokenStorage.saveUser(data['user'] as Map<String, dynamic>);

    return UserModel.fromJson(data['user'] as Map<String, dynamic>);
  }

  /// Loads the cached user from SharedPreferences (auto-login).
  Future<UserModel?> getCachedUser() async {
    final userData = await TokenStorage.getUser();
    if (userData == null) return null;
    return UserModel.fromJson(userData);
  }

  /// Clears all auth data (logout).
  Future<void> logout() async {
    await TokenStorage.clear();
  }
}
