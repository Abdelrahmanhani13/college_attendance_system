import 'package:mongo_dart/mongo_dart.dart';

/// Singleton class to manage MongoDB connection.
/// Ensures only one connection is open throughout the app lifecycle.
class MongoConnection {
  MongoConnection._();

  static final MongoConnection _instance = MongoConnection._();
  static MongoConnection get instance => _instance;

  Db? _db;

  /// MongoDB connection URI — change this to match your environment.
  static const String _connectionString =
      'mongodb://127.0.0.1:27017/college_attendance';

  /// Returns an open database connection.
  /// Creates one if it doesn't exist or reconnects if closed.
  Future<Db> getDatabase() async {
    if (_db == null || !_db!.isConnected) {
      _db = Db(_connectionString);
      await _db!.open();
      print('✅ Connected to MongoDB: $_connectionString');
    }
    return _db!;
  }

  /// Closes the database connection gracefully.
  Future<void> close() async {
    if (_db != null && _db!.isConnected) {
      await _db!.close();
      print('🔒 MongoDB connection closed.');
    }
  }
}
