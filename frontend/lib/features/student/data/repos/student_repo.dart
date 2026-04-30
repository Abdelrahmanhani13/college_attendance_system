import 'package:college_attendance_app/core/api/api_constants.dart';
import 'package:college_attendance_app/core/api/api_service.dart';
import 'package:college_attendance_app/features/student/data/models/attendance_model.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';

/// Repository for student-related API calls.
class StudentRepo {
  final ApiService _api = ApiService.instance;

  /// Fetches courses the student is enrolled in.
  Future<List<CourseModel>> getCourses() async {
    final response = await _api.get(ApiConstants.studentCourses);
    final body = response.data as Map<String, dynamic>;
    final data = body['data'] as List;
    return data
        .map((e) => CourseModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Fetches attendance records, optionally filtered by courseId.
  Future<List<AttendanceModel>> getAttendance({String? courseId}) async {
    final response = await _api.get(
      ApiConstants.studentAttendance,
      queryParameters: courseId != null ? {'course_id': courseId} : null,
    );
    final body = response.data as Map<String, dynamic>;
    final data = body['data'] as List;
    return data
        .map((e) => AttendanceModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
