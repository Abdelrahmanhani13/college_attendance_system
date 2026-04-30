import 'package:college_attendance_app/features/doctor/data/models/student_model.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';
import 'package:equatable/equatable.dart';

abstract class DoctorState extends Equatable {
  const DoctorState();
  @override
  List<Object?> get props => [];
}

class DoctorInitial extends DoctorState {}

class DoctorLoading extends DoctorState {}

/// Doctor's courses loaded.
class DoctorCoursesLoaded extends DoctorState {
  const DoctorCoursesLoaded(this.courses);
  final List<CourseModel> courses;
  @override
  List<Object?> get props => [courses];
}

/// Students for a course loaded.
class DoctorStudentsLoaded extends DoctorState {
  const DoctorStudentsLoaded(this.students);
  final List<StudentModel> students;
  @override
  List<Object?> get props => [students];
}

/// Attendance marked successfully.
class DoctorAttendanceMarked extends DoctorState {
  const DoctorAttendanceMarked(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}

class DoctorError extends DoctorState {
  const DoctorError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
