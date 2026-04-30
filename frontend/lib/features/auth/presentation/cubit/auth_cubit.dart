import 'package:college_attendance_app/core/errors/failures.dart';
import 'package:college_attendance_app/features/auth/data/repos/auth_repo.dart';
import 'package:college_attendance_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit managing authentication state.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepo) : super(AuthInitial());

  final AuthRepo _authRepo;

  /// Checks if the user is already logged in (auto-login).
  Future<void> checkAuth() async {
    final user = await _authRepo.getCachedUser();
    if (user != null) {
      emit(AuthAuthenticated(user));
    } else {
      emit(AuthUnauthenticated());
    }
  }

  /// Logs in the user with email and password.
  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final user = await _authRepo.login(
        email: email,
        password: password,
      );
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(getErrorMessage(e)));
    }
  }

  /// Registers a new user.
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    emit(AuthLoading());
    try {
      final user = await _authRepo.register(
        name: name,
        email: email,
        password: password,
        role: role,
      );
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(getErrorMessage(e)));
    }
  }

  /// Logs out the user and clears stored data.
  Future<void> logout() async {
    await _authRepo.logout();
    emit(AuthUnauthenticated());
  }
}
