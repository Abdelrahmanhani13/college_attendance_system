import 'package:dart_frog/dart_frog.dart';

/// Root index route — health check endpoint.
Response onRequest(RequestContext context) {
  return Response.json(
    body: {
      'success': true,
      'message': 'College Attendance System API is running 🚀',
      'version': '1.0.0',
      'endpoints': {
        'auth': ['/auth/login', '/auth/register'],
        'student': ['/student/courses', '/student/attendance'],
        'doctor': ['/doctor/students', '/doctor/mark_attendance'],
        'admin': ['/admin/add_user', '/admin/add_course'],
      },
    },
  );
}
