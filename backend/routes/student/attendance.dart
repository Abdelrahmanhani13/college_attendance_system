import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/student_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// GET /student/attendance?course_id=xxx
/// Returns attendance records for the authenticated student.
/// Optional query parameter: course_id (filter by course).
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.get) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final payload = context.read<Map<String, dynamic>>();
    final studentId = payload['user_id'] as String;

    // Optional course filter
    final courseId = context.request.uri.queryParameters['course_id'];

    final mongo = context.read<MongoConnection>();
    final service = StudentService(mongo);

    final records = await service.getAttendance(
      studentId,
      courseId: courseId,
    );

    return ApiResponse.success(
      data: records,
      message: 'Attendance fetched successfully',
    );
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.serverError(message: msg);
  }
}
