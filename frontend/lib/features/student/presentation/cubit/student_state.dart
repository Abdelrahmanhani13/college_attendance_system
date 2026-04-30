import 'package:college_attendance_app/features/student/data/models/attendance_model.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';
import 'package:equatable/equatable.dart';

abstract class StudentState extends Equatable {
  const StudentState();
  @override
  List<Object?> get props => [];
}

class StudentInitial extends StudentState {}

class StudentLoading extends StudentState {}

/// Courses loaded successfully.
class StudentCoursesLoaded extends StudentState {
  const StudentCoursesLoaded(this.courses);
  final List<CourseModel> courses;
  @override
  List<Object?> get props => [courses];
}

/// Attendance records loaded successfully.
class StudentAttendanceLoaded extends StudentState {
  const StudentAttendanceLoaded(this.records);
  final List<AttendanceModel> records;
  @override
  List<Object?> get props => [records];
}

class StudentError extends StudentState {
  const StudentError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
