import 'package:college_attendance_app/core/api/api_constants.dart';
import 'package:college_attendance_app/core/api/api_service.dart';

/// Repository for admin-related API calls.
class AdminRepo {
  final ApiService _api = ApiService.instance;

  /// Adds a new user to the system.
  Future<Map<String, dynamic>> addUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final response = await _api.post(
      ApiConstants.adminAddUser,
      data: {
        'name': name,
        'email': email,
        'password': password,
        'role': role,
      },
    );
    final body = response.data as Map<String, dynamic>;
    return body['data'] as Map<String, dynamic>;
  }

  /// Adds a new course to the system.
  Future<Map<String, dynamic>> addCourse({
    required String courseName,
    required String doctorId,
    List<String> students = const [],
    List<Map<String, String>> schedule = const [],
  }) async {
    final response = await _api.post(
      ApiConstants.adminAddCourse,
      data: {
        'course_name': courseName,
        'doctor_id': doctorId,
        'students': students,
        'schedule': schedule,
      },
    );
    final body = response.data as Map<String, dynamic>;
    return body['data'] as Map<String, dynamic>;
  }
}
