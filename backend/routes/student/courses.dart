import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/student_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// GET /student/courses
/// Returns all courses the authenticated student is enrolled in.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.get) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final payload = context.read<Map<String, dynamic>>();
    final studentId = payload['user_id'] as String;

    final mongo = context.read<MongoConnection>();
    final service = StudentService(mongo);

    final courses = await service.getCourses(studentId);

    return ApiResponse.success(
      data: courses,
      message: 'Courses fetched successfully',
    );
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.serverError(message: msg);
  }
}
