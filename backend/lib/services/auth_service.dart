import 'package:backend/core/db/mongo_connection.dart';
import 'package:backend/models/user_model.dart';
import 'package:backend/utils/jwt_utils.dart';
import 'package:backend/utils/password_utils.dart';
import 'package:mongo_dart/mongo_dart.dart';

/// Service handling authentication logic (login & register).
class AuthService {
  AuthService(this._mongo);

  final MongoConnection _mongo;

  /// Registers a new user. Returns a map with user data and JWT token.
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    final db = await _mongo.getDatabase();
    final users = db.collection('users');

    // Check if email already exists
    final existing = await users.findOne(where.eq('email', email));
    if (existing != null) {
      throw Exception('Email already registered');
    }

    // Validate role
    if (!['student', 'doctor', 'admin'].contains(role)) {
      throw Exception('Invalid role. Must be student, doctor, or admin');
    }

    // Hash password and create user
    final hashedPassword = PasswordUtils.hashPassword(password);
    final user = UserModel(
      name: name,
      email: email,
      password: hashedPassword,
      role: role,
    );

    final result = await users.insertOne(user.toMap());
    final userId = (result.id as ObjectId).toHexString();

    // Generate JWT token
    final token = JwtUtils.generateToken(
      userId: userId,
      email: email,
      role: role,
    );

    return {
      'user': {
        'id': userId,
        'name': name,
        'email': email,
        'role': role,
        'courses': <String>[],
      },
      'token': token,
    };
  }

  /// Logs in a user. Returns a map with user data and JWT token.
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final db = await _mongo.getDatabase();
    final users = db.collection('users');

    // Find user by email
    final doc = await users.findOne(where.eq('email', email));
    if (doc == null) {
      throw Exception('Invalid email or password');
    }

    final user = UserModel.fromMap(doc);

    // Verify password
    if (!PasswordUtils.verifyPassword(password, user.password)) {
      throw Exception('Invalid email or password');
    }

    // Generate JWT token
    final token = JwtUtils.generateToken(
      userId: user.id!,
      email: user.email,
      role: user.role,
    );

    return {
      'user': user.toSafeMap(),
      'token': token,
    };
  }
}
