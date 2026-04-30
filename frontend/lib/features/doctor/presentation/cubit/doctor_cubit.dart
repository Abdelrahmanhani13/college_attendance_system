import 'package:college_attendance_app/core/errors/failures.dart';
import 'package:college_attendance_app/features/doctor/data/repos/doctor_repo.dart';
import 'package:college_attendance_app/features/doctor/presentation/cubit/doctor_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit managing doctor data state.
class DoctorCubit extends Cubit<DoctorState> {
  DoctorCubit(this._repo) : super(DoctorInitial());

  final DoctorRepo _repo;

  /// Loads doctor's assigned courses.
  Future<void> loadCourses() async {
    emit(DoctorLoading());
    try {
      final courses = await _repo.getDoctorCourses();
      emit(DoctorCoursesLoaded(courses));
    } catch (e) {
      emit(DoctorError(getErrorMessage(e)));
    }
  }

  /// Loads students enrolled in a specific course.
  Future<void> loadStudents(String courseId) async {
    emit(DoctorLoading());
    try {
      final students = await _repo.getStudents(courseId);
      emit(DoctorStudentsLoaded(students));
    } catch (e) {
      emit(DoctorError(getErrorMessage(e)));
    }
  }

  /// Marks attendance for a student.
  Future<void> markAttendance({
    required String courseId,
    required String studentId,
    required String status,
  }) async {
    emit(DoctorLoading());
    try {
      await _repo.markAttendance(
        courseId: courseId,
        studentId: studentId,
        status: status,
      );
      emit(const DoctorAttendanceMarked('Attendance marked successfully'));
    } catch (e) {
      emit(DoctorError(getErrorMessage(e)));
    }
  }
}
