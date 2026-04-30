import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/doctor_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// GET /doctor/students?course_id=xxx
/// Returns all students enrolled in the specified course.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.get) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final payload = context.read<Map<String, dynamic>>();
    final doctorId = payload['user_id'] as String;

    final courseId = context.request.uri.queryParameters['course_id'];
    if (courseId == null || courseId.isEmpty) {
      return ApiResponse.error(message: 'course_id query parameter is required');
    }

    final mongo = context.read<MongoConnection>();
    final service = DoctorService(mongo);

    final students = await service.getStudents(
      doctorId: doctorId,
      courseId: courseId,
    );

    return ApiResponse.success(
      data: students,
      message: 'Students fetched successfully',
    );
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.serverError(message: msg);
  }
}
