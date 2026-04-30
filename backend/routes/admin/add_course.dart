import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/admin_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// POST /admin/add_course
/// Body: {
///   "course_name": "Data Structures",
///   "doctor_id": "...",
///   "students": ["id1", "id2"],
///   "schedule": [{"day": "Monday", "time": "10:00 AM"}]
/// }
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final body = await context.request.json() as Map<String, dynamic>;

    final courseName = body['course_name'] as String?;
    final doctorId = body['doctor_id'] as String?;
    final students = (body['students'] as List?)
            ?.map((e) => e.toString())
            .toList() ??
        [];
    final schedule = (body['schedule'] as List?)
            ?.map((e) => Map<String, String>.from(e as Map))
            .toList() ??
        [];

    if (courseName == null || courseName.isEmpty) {
      return ApiResponse.error(message: 'course_name is required');
    }
    if (doctorId == null || doctorId.isEmpty) {
      return ApiResponse.error(message: 'doctor_id is required');
    }

    final mongo = context.read<MongoConnection>();
    final service = AdminService(mongo);

    final result = await service.addCourse(
      courseName: courseName,
      doctorId: doctorId,
      students: students,
      schedule: schedule,
    );

    return ApiResponse.success(
      data: result,
      message: 'Course added successfully',
      statusCode: 201,
    );
  } on FormatException {
    return ApiResponse.error(message: 'Invalid JSON body');
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.error(message: msg);
  }
}
