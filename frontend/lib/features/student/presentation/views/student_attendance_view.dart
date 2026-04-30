import 'package:college_attendance_app/core/theme/app_colors.dart';
import 'package:college_attendance_app/core/widgets/custom_error_widget.dart';
import 'package:college_attendance_app/core/widgets/loading_widget.dart';
import 'package:college_attendance_app/features/student/data/models/attendance_model.dart';
import 'package:college_attendance_app/features/student/data/models/course_model.dart';
import 'package:college_attendance_app/features/student/data/repos/student_repo.dart';
import 'package:college_attendance_app/features/student/presentation/cubit/student_cubit.dart';
import 'package:college_attendance_app/features/student/presentation/cubit/student_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:college_attendance_app/core/utils/date_formatter.dart';
import 'package:google_fonts/google_fonts.dart';

/// Shows attendance records for a specific course.
class StudentAttendanceView extends StatelessWidget {
  const StudentAttendanceView({super.key, required this.course});

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StudentCubit(StudentRepo())..loadAttendance(courseId: course.id),
      child: Scaffold(
        appBar: AppBar(title: Text(course.courseName)),
        body: BlocBuilder<StudentCubit, StudentState>(
          builder: (context, state) {
            if (state is StudentLoading) {
              return const LoadingWidget(message: 'Loading attendance...');
            }
            if (state is StudentError) {
              return CustomErrorWidget(
                message: state.message,
                onRetry: () => context.read<StudentCubit>().loadAttendance(
                      courseId: course.id,
                    ),
              );
            }
            if (state is StudentAttendanceLoaded) {
              if (state.records.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_note_outlined, size: 64, color: AppColors.textHint),
                      SizedBox(height: 16),
                      Text(
                        'No attendance records yet',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                      ),
                    ],
                  ),
                );
              }
              return _AttendanceList(records: state.records);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _AttendanceList extends StatelessWidget {
  const _AttendanceList({required this.records});
  final List<AttendanceModel> records;

  @override
  Widget build(BuildContext context) {
    // Calculate stats
    final present = records.where((r) => r.status == 'present').length;
    final absent = records.where((r) => r.status == 'absent').length;
    final late = records.where((r) => r.status == 'late').length;
    final percentage = records.isNotEmpty
        ? ((present + late) / records.length * 100).toStringAsFixed(1)
        : '0.0';

    return Column(
      children: [
        // ── Stats Header ──
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatItem(label: 'Present', value: '$present', color: AppColors.success),
              _StatItem(label: 'Absent', value: '$absent', color: AppColors.error),
              _StatItem(label: 'Late', value: '$late', color: AppColors.warning),
              _StatItem(label: 'Rate', value: '$percentage%', color: AppColors.accent),
            ],
          ),
        ),

        // ── Records List ──
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: records.length,
            itemBuilder: (context, index) {
              final record = records[index];
              return _AttendanceCard(record: record);
            },
          ),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.white70),
        ),
      ],
    );
  }
}


class _AttendanceCard extends StatelessWidget {
  const _AttendanceCard({required this.record});
  final AttendanceModel record;

  @override
  Widget build(BuildContext context) {
    final statusColor = record.status == 'present'
        ? AppColors.success
        : record.status == 'late'
            ? AppColors.warning
            : AppColors.error;

    final statusIcon = record.status == 'present'
        ? Icons.check_circle_rounded
        : record.status == 'late'
            ? Icons.access_time_rounded
            : Icons.cancel_rounded;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(statusIcon, color: statusColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormatter.formatReadableDate(record.date),
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        record.status[0].toUpperCase() + record.status.substring(1),
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: statusColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      DateFormatter.getDayName(record.date),
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
