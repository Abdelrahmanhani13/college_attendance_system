import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/services/doctor_service.dart';
import 'package:backend/utils/response_utils.dart';
import 'package:dart_frog/dart_frog.dart';

/// GET /doctor/courses
/// Returns all courses assigned to the authenticated doctor.
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.get) {
    return ApiResponse.methodNotAllowed();
  }

  try {
    final payload = context.read<Map<String, dynamic>>();
    final doctorId = payload['user_id'] as String;

    final mongo = context.read<MongoConnection>();
    final service = DoctorService(mongo);

    final courses = await service.getDoctorCourses(doctorId);

    return ApiResponse.success(
      data: courses,
      message: 'Doctor courses fetched successfully',
    );
  } on Exception catch (e) {
    final msg = e.toString().replaceFirst('Exception: ', '');
    return ApiResponse.serverError(message: msg);
  }
}
