import 'package:college_attendance_app/core/theme/app_colors.dart';
import 'package:college_attendance_app/core/widgets/custom_error_widget.dart';
import 'package:college_attendance_app/core/widgets/loading_widget.dart';
import 'package:college_attendance_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';
import 'package:college_attendance_app/features/student/data/repos/student_repo.dart';
import 'package:college_attendance_app/features/student/presentation/cubit/student_cubit.dart';
import 'package:college_attendance_app/features/student/presentation/cubit/student_state.dart';
import 'package:college_attendance_app/features/student/presentation/views/student_attendance_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Student home — displays enrolled courses.
class StudentHomeView extends StatelessWidget {
  const StudentHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StudentCubit(StudentRepo())..loadCourses(),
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
        body: BlocBuilder<StudentCubit, StudentState>(
          builder: (context, state) {
            if (state is StudentLoading) {
              return const LoadingWidget(message: 'Loading courses...');
            }
            if (state is StudentError) {
              return CustomErrorWidget(
                message: state.message,
                onRetry: () => context.read<StudentCubit>().loadCourses(),
              );
            }
            if (state is StudentCoursesLoaded) {
              if (state.courses.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.book_outlined, size: 64, color: AppColors.textHint),
                      SizedBox(height: 16),
                      Text(
                        'No courses enrolled yet',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                      ),
                    ],
                  ),
                );
              }
              return _CoursesList(courses: state.courses);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _CoursesList extends StatelessWidget {
  const _CoursesList({required this.courses});
  final List<CourseModel> courses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return _CourseCard(course: course);
      },
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course});
  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.15)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StudentAttendanceView(course: course),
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
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.class_rounded, color: Colors.white, size: 24),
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
                        '${course.students.length} students enrolled',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      if (course.schedule.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          course.schedule
                              .map((s) => '${s['day']} ${s['time']}')
                              .join(' • '),
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.accent,
                          ),
                        ),
                      ],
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
  }
}
