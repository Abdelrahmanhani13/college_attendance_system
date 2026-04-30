import 'package:college_attendance_app/core/theme/app_theme.dart';
import 'package:college_attendance_app/features/admin/presentation/views/admin_home_view.dart';
import 'package:college_attendance_app/features/auth/data/repos/auth_repo.dart';
import 'package:college_attendance_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:college_attendance_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:college_attendance_app/features/auth/presentation/views/login_view.dart';
import 'package:college_attendance_app/features/doctor/presentation/views/doctor_home_view.dart';
import 'package:college_attendance_app/features/student/presentation/views/student_home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CollegeAttendanceApp());
}

/// Root application widget.
class CollegeAttendanceApp extends StatelessWidget {
  const CollegeAttendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(AuthRepo())..checkAuth(),
      child: MaterialApp(
        title: 'College Attendance System',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const _AuthGate(),
      ),
    );
  }
}

/// Listens to auth state and navigates accordingly.
class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        // Still checking cached auth
        if (state is AuthInitial) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Authenticated — route by role
        if (state is AuthAuthenticated) {
          return _buildHomeForRole(state.user.role);
        }

        // Unauthenticated or error — show login
        return const LoginView();
      },
    );
  }

  /// Returns the appropriate home view based on user role.
  Widget _buildHomeForRole(String role) {
    switch (role) {
      case 'student':
        return const StudentHomeView();
      case 'doctor':
        return const DoctorHomeView();
      case 'admin':
        return const AdminHomeView();
      default:
        return const LoginView();
    }
  }
}
