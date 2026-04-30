import 'package:college_attendance_app/core/theme/app_colors.dart';
import 'package:college_attendance_app/core/widgets/custom_error_widget.dart';
import 'package:college_attendance_app/core/widgets/loading_widget.dart';
import 'package:college_attendance_app/features/doctor/data/models/student_model.dart';
import 'package:college_attendance_app/features/doctor/data/repos/doctor_repo.dart';
import 'package:college_attendance_app/features/doctor/presentation/cubit/doctor_cubit.dart';
import 'package:college_attendance_app/features/doctor/presentation/cubit/doctor_state.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:college_attendance_app/core/utils/date_formatter.dart';
import 'package:google_fonts/google_fonts.dart';

/// Screen where the doctor marks attendance for students.
class MarkAttendanceView extends StatelessWidget {
  const MarkAttendanceView({super.key, required this.course});

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DoctorCubit(DoctorRepo())..loadStudents(course.id),
      child: _MarkAttendanceBody(course: course),
    );
  }
}

class _MarkAttendanceBody extends StatefulWidget {
  const _MarkAttendanceBody({required this.course});
  final CourseModel course;

  @override
  State<_MarkAttendanceBody> createState() => _MarkAttendanceBodyState();
}

class _MarkAttendanceBodyState extends State<_MarkAttendanceBody> {
  /// Tracks selected status for each student: studentId -> status.
  final Map<String, String> _attendanceMap = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.course.courseName)),
      body: BlocConsumer<DoctorCubit, DoctorState>(
        listener: (context, state) {
          if (state is DoctorAttendanceMarked) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
            // Reload students after marking
            context.read<DoctorCubit>().loadStudents(widget.course.id);
          }
          if (state is DoctorError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is DoctorLoading) {
            return const LoadingWidget(message: 'Loading students...');
          }
          if (state is DoctorError) {
            return CustomErrorWidget(
              message: state.message,
              onRetry: () =>
                  context.read<DoctorCubit>().loadStudents(widget.course.id),
            );
          }
          if (state is DoctorStudentsLoaded) {
            if (state.students.isEmpty) {
              return const Center(
                child: Text(
                  'No students enrolled',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                ),
              );
            }
            return _StudentsList(
              students: state.students,
              courseId: widget.course.id,
              attendanceMap: _attendanceMap,
              onStatusChanged: (studentId, status) {
                setState(() => _attendanceMap[studentId] = status);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}


class _StudentsList extends StatelessWidget {
  const _StudentsList({
    required this.students,
    required this.courseId,
    required this.attendanceMap,
    required this.onStatusChanged,
  });

  final List<StudentModel> students;
  final String courseId;
  final Map<String, String> attendanceMap;
  final void Function(String studentId, String status) onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── Date Header ──
        Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.calendar_today_rounded,
                    color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recording Attendance for:',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    DateFormatter.formatReadableDate(DateTime.now().toIso8601String()),
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // ── Students ──
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              final currentStatus = attendanceMap[student.id] ?? 'present';
              return _StudentAttendanceCard(
                student: student,
                status: currentStatus,
                onStatusChanged: (status) {
                  onStatusChanged(student.id, status);
                },
                onSubmit: () {
                  context.read<DoctorCubit>().markAttendance(
                        courseId: courseId,
                        studentId: student.id,
                        status: currentStatus,
                      );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _StudentAttendanceCard extends StatelessWidget {
  const _StudentAttendanceCard({
    required this.student,
    required this.status,
    required this.onStatusChanged,
    required this.onSubmit,
  });

  final StudentModel student;
  final String status;
  final ValueChanged<String> onStatusChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Student info
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                child: Text(
                  student.name.isNotEmpty ? student.name[0].toUpperCase() : '?',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      student.email,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Status buttons
          Row(
            children: [
              _StatusChip(
                label: 'Present',
                color: AppColors.success,
                isSelected: status == 'present',
                onTap: () => onStatusChanged('present'),
              ),
              const SizedBox(width: 8),
              _StatusChip(
                label: 'Absent',
                color: AppColors.error,
                isSelected: status == 'absent',
                onTap: () => onStatusChanged('absent'),
              ),
              const SizedBox(width: 8),
              _StatusChip(
                label: 'Late',
                color: AppColors.warning,
                isSelected: status == 'late',
                onTap: () => onStatusChanged('late'),
              ),
              const Spacer(),
              // Submit button
              GestureDetector(
                onTap: onSubmit,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : AppColors.textHint.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? color : AppColors.textHint,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
