/// Frontend user model matching the backend's safe user output.
class UserModel {
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.courses = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['role'] as String? ?? '',
      courses: List<String>.from(json['courses'] as List? ?? []),
    );
  }

  final String id;
  final String name;
  final String email;
  final String role;
  final List<String> courses;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'courses': courses,
    };
  }
}
