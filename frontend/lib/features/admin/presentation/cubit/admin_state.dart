import 'package:equatable/equatable.dart';

abstract class AdminState extends Equatable {
  const AdminState();
  @override
  List<Object?> get props => [];
}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}

/// Operation completed successfully.
class AdminSuccess extends AdminState {
  const AdminSuccess(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}

class AdminError extends AdminState {
  const AdminError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
