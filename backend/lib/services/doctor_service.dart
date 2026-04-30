import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/models/attendance_model.dart';
import 'package:backend/models/user_model.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Service handling doctor-specific operations.
class DoctorService {
  DoctorService(this._mongo);

  final MongoConnection _mongo;

  /// Fetches all students enrolled in a specific course taught by the doctor.
  Future<List<Map<String, dynamic>>> getStudents({
    required String doctorId,
    required String courseId,
  }) async {
    final db = await _mongo.getDatabase();
    final courses = db.collection('courses');
    final users = db.collection('users');

    // Verify the course belongs to this doctor
    final course = await courses.findOne(
      where.eq('_id', ObjectId.fromHexString(courseId)).eq('doctor_id', doctorId),
    );
    if (course == null) {
      throw Exception('Course not found or access denied');
    }

    final studentIds = List<String>.from(course['students'] as List? ?? []);
    if (studentIds.isEmpty) return [];

    // Fetch all student details
    final studentObjectIds =
        studentIds.map(ObjectId.fromHexString).toList();
    final docs = await users
        .find(where.oneFrom('_id', studentObjectIds))
        .toList();

    return docs.map((doc) => UserModel.fromMap(doc).toSafeMap()).toList();
  }

  /// Fetches all courses assigned to this doctor.
  Future<List<Map<String, dynamic>>> getDoctorCourses(String doctorId) async {
    final db = await _mongo.getDatabase();
    final courses = db.collection('courses');

    final docs = await courses.find(where.eq('doctor_id', doctorId)).toList();

    return docs.map((doc) {
      final id = (doc['_id'] as ObjectId).toHexString();
      return {
        'id': id,
        'course_name': doc['course_name'],
        'doctor_id': doc['doctor_id'],
        'students': doc['students'],
        'schedule': doc['schedule'],
      };
    }).toList();
  }

  /// Marks attendance for a student in a course.
  Future<Map<String, dynamic>> markAttendance({
    required String courseId,
    required String studentId,
    required String status,
    required String markedBy,
    DateTime? date,
  }) async {
    final db = await _mongo.getDatabase();
    final attendance = db.collection('attendance');
    final courses = db.collection('courses');

    // Validate status
    if (!['present', 'absent', 'late'].contains(status)) {
      throw Exception('Invalid status. Must be present, absent, or late');
    }

    // Verify course exists and doctor has access
    final course = await courses.findOne(
      where.eq('_id', ObjectId.fromHexString(courseId)).eq('doctor_id', markedBy),
    );
    if (course == null) {
      throw Exception('Course not found or access denied');
    }

    // Verify student is enrolled in the course
    final students = List<String>.from(course['students'] as List? ?? []);
    if (!students.contains(studentId)) {
      throw Exception('Student is not enrolled in this course');
    }

    final attendanceDate = date ?? DateTime.now();

    // Check if attendance already marked for this student/course/date
    final existingQuery = where
        .eq('student_id', studentId)
        .eq('course_id', courseId)
        .eq('date', attendanceDate.toIso8601String().substring(0, 10));

    final existing = await attendance.findOne(existingQuery);

    if (existing != null) {
      // Update existing attendance
      await attendance.updateOne(
        where.eq('_id', existing['_id']),
        modify.set('status', status).set('marked_by', markedBy),
      );

      return AttendanceModel(
        id: (existing['_id'] as ObjectId).toHexString(),
        studentId: studentId,
        courseId: courseId,
        date: attendanceDate,
        status: status,
        markedBy: markedBy,
      ).toJson();
    }

    // Create new attendance record
    final record = AttendanceModel(
      studentId: studentId,
      courseId: courseId,
      date: attendanceDate,
      status: status,
      markedBy: markedBy,
    );

    // Store date as date-only string for easier querying
    final map = record.toMap();
    map['date'] = attendanceDate.toIso8601String().substring(0, 10);

    final result = await attendance.insertOne(map);
    final recordId = (result.id as ObjectId).toHexString();

    return {
      'id': recordId,
      ...record.toJson(),
      'date': map['date'],
    };
  }
}
