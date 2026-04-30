import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/models/attendance_model.dart';
import 'package:backend/models/course_model.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Service handling student-specific operations.
class StudentService {
  StudentService(this._mongo);

  final MongoConnection _mongo;

  /// Fetches all courses a student is enrolled in.
  Future<List<Map<String, dynamic>>> getCourses(String studentId) async {
    final db = await _mongo.getDatabase();
    final courses = db.collection('courses');

    // Find courses where the student ID is in the students array
    final docs = await courses
        .find(where.eq('students', studentId))
        .toList();

    return docs.map((doc) => CourseModel.fromMap(doc).toJson()).toList();
  }

  /// Fetches attendance records for a student.
  /// Optionally filter by courseId.
  Future<List<Map<String, dynamic>>> getAttendance(
    String studentId, {
    String? courseId,
  }) async {
    final db = await _mongo.getDatabase();
    final attendance = db.collection('attendance');

    var query = where.eq('student_id', studentId);
    if (courseId != null && courseId.isNotEmpty) {
      query = query.eq('course_id', courseId);
    }

    // Sort by date descending (newest first)
    query = query.sortBy('date', descending: true);

    final docs = await attendance.find(query).toList();

    return docs.map((doc) => AttendanceModel.fromMap(doc).toJson()).toList();
  }
}
