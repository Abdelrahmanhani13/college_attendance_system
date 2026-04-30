// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, implicit_dynamic_list_literal

import 'dart:io';

import 'package:dart_frog/dart_frog.dart';


import '../routes/index.dart' as index;
import '../routes/student/courses.dart' as student_courses;
import '../routes/student/attendance.dart' as student_attendance;
import '../routes/doctor/students.dart' as doctor_students;
import '../routes/doctor/mark_attendance.dart' as doctor_mark_attendance;
import '../routes/doctor/courses.dart' as doctor_courses;
import '../routes/auth/register.dart' as auth_register;
import '../routes/auth/login.dart' as auth_login;
import '../routes/admin/add_user.dart' as admin_add_user;
import '../routes/admin/add_course.dart' as admin_add_course;

import '../routes/_middleware.dart' as middleware;
import '../routes/student/_middleware.dart' as student_middleware;
import '../routes/doctor/_middleware.dart' as doctor_middleware;
import '../routes/admin/_middleware.dart' as admin_middleware;

void main() async {
  final address = InternetAddress.tryParse('0.0.0.0') ?? InternetAddress.anyIPv6;
  final port = int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;
  hotReload(() => createServer(address, port));
}

Future<HttpServer> createServer(InternetAddress address, int port) {
  final handler = Cascade().add(buildRootHandler()).handler;
  return serve(handler, address, port);
}

Handler buildRootHandler() {
  final pipeline = const Pipeline().addMiddleware(middleware.middleware);
  final router = Router()
    ..mount('/', (context) => buildHandler()(context))
    ..mount('/student', (context) => buildStudentHandler()(context))
    ..mount('/doctor', (context) => buildDoctorHandler()(context))
    ..mount('/auth', (context) => buildAuthHandler()(context))
    ..mount('/admin', (context) => buildAdminHandler()(context));
  return pipeline.addHandler(router);
}

Handler buildHandler() {
  final pipeline = const Pipeline();
  final router = Router()
    ..all('/', (context) => index.onRequest(context,));
  return pipeline.addHandler(router);
}

Handler buildStudentHandler() {
  final pipeline = const Pipeline().addMiddleware(student_middleware.middleware);
  final router = Router()
    ..all('/attendance', (context) => student_attendance.onRequest(context,))..all('/courses', (context) => student_courses.onRequest(context,));
  return pipeline.addHandler(router);
}

Handler buildDoctorHandler() {
  final pipeline = const Pipeline().addMiddleware(doctor_middleware.middleware);
  final router = Router()
    ..all('/courses', (context) => doctor_courses.onRequest(context,))..all('/mark_attendance', (context) => doctor_mark_attendance.onRequest(context,))..all('/students', (context) => doctor_students.onRequest(context,));
  return pipeline.addHandler(router);
}

Handler buildAuthHandler() {
  final pipeline = const Pipeline();
  final router = Router()
    ..all('/login', (context) => auth_login.onRequest(context,))..all('/register', (context) => auth_register.onRequest(context,));
  return pipeline.addHandler(router);
}

Handler buildAdminHandler() {
  final pipeline = const Pipeline().addMiddleware(admin_middleware.middleware);
  final router = Router()
    ..all('/add_course', (context) => admin_add_course.onRequest(context,))..all('/add_user', (context) => admin_add_user.onRequest(context,));
  return pipeline.addHandler(router);
}

