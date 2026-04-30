/// Simple student model used in the doctor's view.
class StudentModel {
  StudentModel({
    required this.id,
    required this.name,
    required this.email,
    this.role = 'student',
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['role'] as String? ?? 'student',
    );
  }

  final String id;
  final String name;
  final String email;
  final String role;
}
