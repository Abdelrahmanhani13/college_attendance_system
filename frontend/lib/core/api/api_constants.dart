/// Centralized API configuration constants.
class ApiConstants {
  ApiConstants._();

  /// Base URL for the Dart Frog backend.
  /// Use 192.168.1.5 for Physical Device, 10.0.2.2 for Android Emulator.
  static const String baseUrl = 'http://192.168.1.5:8080'; 
  // static const String baseUrl = 'http://10.0.2.2:8080'; 


  // ── Auth ──
  static const String login = '/auth/login';
  static const String register = '/auth/register';

  // ── Student ──
  static const String studentCourses = '/student/courses';
  static const String studentAttendance = '/student/attendance';

  // ── Doctor ──
  static const String doctorCourses = '/doctor/courses';
  static const String doctorStudents = '/doctor/students';
  static const String doctorMarkAttendance = '/doctor/mark_attendance';

  // ── Admin ──
  static const String adminAddUser = '/admin/add_user';
  static const String adminAddCourse = '/admin/add_course';
}
