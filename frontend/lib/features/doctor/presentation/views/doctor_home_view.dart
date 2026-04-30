import 'package:college_attendance_app/core/theme/app_colors.dart';
import 'package:college_attendance_app/core/widgets/custom_error_widget.dart';
import 'package:college_attendance_app/core/widgets/loading_widget.dart';
import 'package:college_attendance_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:college_attendance_app/features/doctor/data/repos/doctor_repo.dart';
import 'package:college_attendance_app/features/doctor/presentation/cubit/doctor_cubit.dart';
import 'package:college_attendance_app/features/doctor/presentation/cubit/doctor_state.dart';
import 'package:college_attendance_app/features/doctor/presentation/views/mark_attendance_view.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Doctor home — displays assigned courses.
class DoctorHomeView extends StatelessWidget {
  const DoctorHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DoctorCubit(DoctorRepo())..loadCourses(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Courses'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout_rounded),
              onPressed: () => context.read<AuthCubit>().logout(),
            ),
          ],
        ),
        body: BlocBuilder<DoctorCubit, DoctorState>(
          builder: (context, state) {
            if (state is DoctorLoading) {
              return const LoadingWidget(message: 'Loading courses...');
            }
            if (state is DoctorError) {
              return CustomErrorWidget(
                message: state.message,
                onRetry: () => context.read<DoctorCubit>().loadCourses(),
              );
            }
            if (state is DoctorCoursesLoaded) {
              if (state.courses.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.school_outlined, size: 64, color: AppColors.textHint),
                      SizedBox(height: 16),
                      Text(
                        'No courses assigned yet',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                      ),
                    ],
                  ),
                );
              }
              return _DoctorCoursesList(courses: state.courses);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _DoctorCoursesList extends StatelessWidget {
  const _DoctorCoursesList({required this.courses});
  final List<CourseModel> courses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            gradient: AppColors.cardGradient,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.accent.withOpacity(0.15)),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MarkAttendanceView(course: course),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.people_alt_rounded,
                          color: AppColors.accent, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.courseName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${course.students.length} students',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
