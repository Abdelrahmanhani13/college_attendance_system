import 'package:college_attendance_app/core/errors/failures.dart';
import 'package:college_attendance_app/features/admin/data/repos/admin_repo.dart';
import 'package:college_attendance_app/features/admin/presentation/cubit/admin_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit managing admin operations.
class AdminCubit extends Cubit<AdminState> {
  AdminCubit(this._repo) : super(AdminInitial());

  final AdminRepo _repo;

  /// Adds a new user.
  Future<void> addUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    emit(AdminLoading());
    try {
      await _repo.addUser(
        name: name,
        email: email,
        password: password,
        role: role,
      );
      emit(const AdminSuccess('User added successfully'));
    } catch (e) {
      emit(AdminError(getErrorMessage(e)));
    }
  }

  /// Adds a new course.
  Future<void> addCourse({
    required String courseName,
    required String doctorId,
    List<String> students = const [],
    List<Map<String, String>> schedule = const [],
  }) async {
    emit(AdminLoading());
    try {
      await _repo.addCourse(
        courseName: courseName,
        doctorId: doctorId,
        students: students,
        schedule: schedule,
      );
      emit(const AdminSuccess('Course added successfully'));
    } catch (e) {
      emit(AdminError(getErrorMessage(e)));
    }
  }

  /// Resets the state back to initial (used after showing success/error).
  void reset() => emit(AdminInitial());
}
