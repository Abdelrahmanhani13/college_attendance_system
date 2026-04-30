import 'package:college_attendance_app/core/errors/failures.dart';
import 'package:college_attendance_app/features/student/data/repos/student_repo.dart';
import 'package:college_attendance_app/features/student/presentation/cubit/student_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit managing student data state.
class StudentCubit extends Cubit<StudentState> {
  StudentCubit(this._repo) : super(StudentInitial());

  final StudentRepo _repo;

  /// Loads all courses the student is enrolled in.
  Future<void> loadCourses() async {
    emit(StudentLoading());
    try {
      final courses = await _repo.getCourses();
      emit(StudentCoursesLoaded(courses));
    } catch (e) {
      emit(StudentError(getErrorMessage(e)));
    }
  }

  /// Loads attendance records, optionally filtered by course.
  Future<void> loadAttendance({String? courseId}) async {
    emit(StudentLoading());
    try {
      final records = await _repo.getAttendance(courseId: courseId);
      emit(StudentAttendanceLoaded(records));
    } catch (e) {
      emit(StudentError(getErrorMessage(e)));
    }
  }
}
