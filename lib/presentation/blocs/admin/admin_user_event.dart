import 'package:equatable/equatable.dart';
import '../../../domain/entities/user.dart';

abstract class AdminUserEvent extends Equatable {
  const AdminUserEvent();

  @override
  List<Object?> get props => [];
}

class LoadUsersEvent extends AdminUserEvent {}

class UpdateUserEvent extends AdminUserEvent {
  final User user;
  const UpdateUserEvent(this.user);

  @override
  List<Object?> get props => [user];
}

class DeleteUserEvent extends AdminUserEvent {
  final int userId;
  const DeleteUserEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}
