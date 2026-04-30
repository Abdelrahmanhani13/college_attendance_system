import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/doctor_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// POST /doctor/mark_attendance
/// Body: { "course_id": "...", "student_id": "...", "status": "present" }
/// Optional: "date": "2024-01-15"
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final payload = context.read<Map<String, dynamic>>();
    final doctorId = payload['user_id'] as String;

    final body = await context.request.json() as Map<String, dynamic>;

    final courseId = body['course_id'] as String?;
    final studentId = body['student_id'] as String?;
    final status = body['status'] as String?;
    final dateStr = body['date'] as String?;

    if (courseId == null || courseId.isEmpty) {
      return ApiResponse.error(message: 'course_id is required');
    }
    if (studentId == null || studentId.isEmpty) {
      return ApiResponse.error(message: 'student_id is required');
    }
    if (status == null || status.isEmpty) {
      return ApiResponse.error(message: 'status is required');
    }

    DateTime? date;
    if (dateStr != null) {
      date = DateTime.tryParse(dateStr);
      if (date == null) {
        return ApiResponse.error(message: 'Invalid date format. Use YYYY-MM-DD');
      }
    }

    final mongo = context.read<MongoConnection>();
    final service = DoctorService(mongo);

    final result = await service.markAttendance(
      courseId: courseId,
      studentId: studentId,
      status: status,
      markedBy: doctorId,
      date: date,
    );

    return ApiResponse.success(
      data: result,
      message: 'Attendance marked successfully',
      statusCode: 201,
    );
  } on FormatException {
    return ApiResponse.error(message: 'Invalid JSON body');
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.error(message: msg);
  }
}
