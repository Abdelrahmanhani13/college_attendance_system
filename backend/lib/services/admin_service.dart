import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/models/course_model.dart';
import 'package:backend/models/user_model.dart';
import 'package:backend/utils/password_utils.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Service handling admin-specific operations.
class AdminService {
  AdminService(this._mongo);

  final MongoConnection _mongo;

  /// Adds a new user to the system.
  Future<Map<String, dynamic>> addUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final db = await _mongo.getDatabase();
    final users = db.collection('users');

    // Check for duplicate email
    final existing = await users.findOne(where.eq('email', email));
    if (existing != null) {
      throw Exception('Email already registered');
    }

    // Validate role
    if (!['student', 'doctor', 'admin'].contains(role)) {
      throw Exception('Invalid role. Must be student, doctor, or admin');
    }

    final hashedPassword = PasswordUtils.hashPassword(password);
    final user = UserModel(
      name: name,
      email: email,
      password: hashedPassword,
      role: role,
    );

    final result = await users.insertOne(user.toMap());
    final userId = (result.id as ObjectId).toHexString();

    return {
      'id': userId,
      'name': name,
      'email': email,
      'role': role,
      'courses': <String>[],
    };
  }

  /// Adds a new course to the system.
  Future<Map<String, dynamic>> addCourse({
    required String courseName,
    required String doctorId,
    List<String> students = const [],
    List<Map<String, String>> schedule = const [],
  }) async {
    final db = await _mongo.getDatabase();
    final courses = db.collection('courses');
    final users = db.collection('users');

    // Verify the doctor exists and has the doctor role
    ObjectId doctorObjectId;
    try {
      doctorObjectId = ObjectId.fromHexString(doctorId);
    } catch (_) {
      throw Exception('Invalid Doctor ID format');
    }

    final doctor = await users.findOne(
      where.eq('_id', doctorObjectId),
    );
    if (doctor == null || doctor['role'] != 'doctor') {
      throw Exception('Invalid doctor ID or user is not a doctor');
    }

    final course = CourseModel(
      courseName: courseName,
      doctorId: doctorId,
      students: students,
      schedule: schedule,
    );

    final result = await courses.insertOne(course.toMap());
    final courseId = (result.id as ObjectId).toHexString();

    // Update doctor's courses list
    await users.updateOne(
      where.eq('_id', ObjectId.fromHexString(doctorId)),
      modify.push('courses', courseId),
    );

    // Update each student's courses list
    for (final studentId in students) {
      ObjectId studentObjectId;
      try {
        studentObjectId = ObjectId.fromHexString(studentId);
      } catch (_) {
        print('⚠️ Skipping invalid student ID: $studentId');
        continue;
      }

      await users.updateOne(
        where.eq('_id', studentObjectId),
        modify.push('courses', courseId),
      );
    }

    return {
      'id': courseId,
      ...course.toJson(),
    };
  }
}
