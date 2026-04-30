import 'package:college_attendance_app/features/auth/data/models/user_model.dart';
import 'package:equatable/equatable.dart';

/// All possible states for the AuthCubit.
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state — no action taken yet.
class AuthInitial extends AuthState {}

/// Loading state — API call in progress.
class AuthLoading extends AuthState {}

/// Authenticated state — user logged in successfully.
class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);
  final UserModel user;

  @override
  List<Object?> get props => [user.id];
}

/// Unauthenticated state — no cached user found.
class AuthUnauthenticated extends AuthState {}

/// Error state — login/register failed.
class AuthError extends AuthState {
  const AuthError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
