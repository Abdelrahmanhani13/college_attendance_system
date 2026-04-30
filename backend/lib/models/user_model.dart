import 'package:mongo_dart/mongo_dart.dart';

/// Represents a user in the system (student, doctor, or admin).
class UserModel {
  UserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    this.id,
    this.courses = const [],
  });

  /// Creates a UserModel from a MongoDB document.
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: (map['_id'] as ObjectId?)?.toHexString(),
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      password: map['password'] as String? ?? '',
      role: map['role'] as String? ?? 'student',
      courses: List<String>.from(map['courses'] as List? ?? []),
    );
  }

  final String? id;
  final String name;
  final String email;
  final String password;
  final String role; // student | doctor | admin
  final List<String> courses; // List of course IDs

  /// Converts this model to a MongoDB-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
      'courses': courses,
    };
  }

  /// Returns a safe version without the password field.
  Map<String, dynamic> toSafeMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'courses': courses,
    };
  }
}
