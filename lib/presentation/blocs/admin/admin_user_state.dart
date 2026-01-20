import 'package:equatable/equatable.dart';
import '../../../domain/entities/user.dart';

abstract class AdminUserState extends Equatable {
  const AdminUserState();

  @override
  List<Object?> get props => [];
}

class AdminUserInitial extends AdminUserState {}

class AdminUserLoading extends AdminUserState {}

class AdminUserLoaded extends AdminUserState {
  final List<User> users;
  const AdminUserLoaded(this.users);

  @override
  List<Object?> get props => [users];
}

class AdminUserOperationSuccess extends AdminUserState {
  final String message;
  const AdminUserOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class AdminUserError extends AdminUserState {
  final String message;
  const AdminUserError(this.message);

  @override
  List<Object?> get props => [message];
}
