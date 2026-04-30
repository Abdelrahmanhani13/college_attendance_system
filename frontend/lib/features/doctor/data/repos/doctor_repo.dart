import 'package:college_attendance_app/core/api/api_constants.dart';
import 'package:college_attendance_app/core/api/api_service.dart';
import 'package:college_attendance_app/features/doctor/data/models/student_model.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';

/// Repository for doctor-related API calls.
class DoctorRepo {
  final ApiService _api = ApiService.instance;

  /// Fetches all courses assigned to the doctor.
  Future<List<CourseModel>> getDoctorCourses() async {
    final response = await _api.get(ApiConstants.doctorCourses);
    final body = response.data as Map<String, dynamic>;
    final data = body['data'] as List;
    return data
        .map((e) => CourseModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Fetches all students in a specific course.
  Future<List<StudentModel>> getStudents(String courseId) async {
    final response = await _api.get(
      ApiConstants.doctorStudents,
      queryParameters: {'course_id': courseId},
    );
    final body = response.data as Map<String, dynamic>;
    final data = body['data'] as List;
    return data
        .map((e) => StudentModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Marks attendance for a student in a course.
  Future<void> markAttendance({
    required String courseId,
    required String studentId,
    required String status,
    String? date,
  }) async {
    await _api.post(
      ApiConstants.doctorMarkAttendance,
      data: {
        'course_id': courseId,
        'student_id': studentId,
        'status': status,
        if (date != null) 'date': date,
      },
    );
  }
}
