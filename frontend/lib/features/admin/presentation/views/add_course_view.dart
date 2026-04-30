import 'package:college_attendance_app/core/theme/app_colors.dart';
import 'package:college_attendance_app/core/widgets/custom_button.dart';
import 'package:college_attendance_app/core/widgets/custom_text_field.dart';
import 'package:college_attendance_app/features/admin/presentation/cubit/admin_cubit.dart';
import 'package:college_attendance_app/features/admin/presentation/cubit/admin_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Form to add a new course.
class AddCourseView extends StatefulWidget {
  const AddCourseView({super.key});

  @override
  State<AddCourseView> createState() => _AddCourseViewState();
}

class _AddCourseViewState extends State<AddCourseView> {
  final _formKey = GlobalKey<FormState>();
  final _courseNameController = TextEditingController();
  final _doctorIdController = TextEditingController();
  final _studentsController = TextEditingController();
  final _scheduleDayController = TextEditingController();
  final _scheduleTimeController = TextEditingController();

  final List<Map<String, String>> _schedule = [];

  @override
  void dispose() {
    _courseNameController.dispose();
    _doctorIdController.dispose();
    _studentsController.dispose();
    _scheduleDayController.dispose();
    _scheduleTimeController.dispose();
    super.dispose();
  }

  void _addScheduleEntry() {
    final day = _scheduleDayController.text.trim();
    final time = _scheduleTimeController.text.trim();
    if (day.isNotEmpty && time.isNotEmpty) {
      setState(() {
        _schedule.add({'day': day, 'time': time});
      });
      _scheduleDayController.clear();
      _scheduleTimeController.clear();
    }
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      // Parse comma-separated student IDs
      final studentsText = _studentsController.text.trim();
      final students = studentsText.isNotEmpty
          ? studentsText.split(',').map((e) => e.trim()).toList()
          : <String>[];

      context.read<AdminCubit>().addCourse(
            courseName: _courseNameController.text.trim(),
            doctorId: _doctorIdController.text.trim(),
            students: students,
            schedule: _schedule,
          );
    }
  }

  void _clearForm() {
    _courseNameController.clear();
    _doctorIdController.clear();
    _studentsController.clear();
    setState(() => _schedule.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Course')),
      body: BlocListener<AdminCubit, AdminState>(
        listener: (context, state) {
          if (state is AdminSuccess) {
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
            _clearForm();
            context.read<AdminCubit>().reset();
          }
          if (state is AdminError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Course Name ──
                CustomTextField(
                  controller: _courseNameController,
                  hintText: 'Course Name',
                  prefixIcon: Icons.book_outlined,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Course name is required' : null,
                ),
                const SizedBox(height: 16),

                // ── Doctor ID ──
                CustomTextField(
                  controller: _doctorIdController,
                  hintText: 'Doctor ID',
                  prefixIcon: Icons.medical_services_outlined,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Doctor ID is required' : null,
                ),
                const SizedBox(height: 16),

                // ── Student IDs (comma-separated) ──
                CustomTextField(
                  controller: _studentsController,
                  hintText: 'Student IDs (comma-separated)',
                  prefixIcon: Icons.people_outline,
                ),
                const SizedBox(height: 24),

                // ── Schedule Section ──
                const Text(
                  'Schedule',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _scheduleDayController,
                        hintText: 'Day (e.g. Monday)',
                        prefixIcon: Icons.calendar_today_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        controller: _scheduleTimeController,
                        hintText: 'Time (e.g. 10:00)',
                        prefixIcon: Icons.access_time,
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _addScheduleEntry,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                if (_schedule.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _schedule.asMap().entries.map((entry) {
                      return Chip(
                        backgroundColor: AppColors.cardBgLight,
                        label: Text(
                          '${entry.value['day']} ${entry.value['time']}',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                          ),
                        ),
                        deleteIconColor: AppColors.error,
                        onDeleted: () {
                          setState(() => _schedule.removeAt(entry.key));
                        },
                      );
                    }).toList(),
                  ),
                ],
                const SizedBox(height: 36),

                // ── Submit ──
                BlocBuilder<AdminCubit, AdminState>(
                  builder: (context, state) {
                    return CustomButton(
                      text: 'Add Course',
                      isLoading: state is AdminLoading,
                      onPressed: _onSubmit,
                      icon: Icons.library_add_rounded,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
