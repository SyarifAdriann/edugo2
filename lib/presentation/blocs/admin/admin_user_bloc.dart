import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_all_users_usecase.dart';
import '../../../domain/usecases/update_user_usecase.dart';
import '../../../domain/usecases/delete_user_usecase.dart';
import 'admin_user_event.dart';
import 'admin_user_state.dart';

class AdminUserBloc extends Bloc<AdminUserEvent, AdminUserState> {
  final GetAllUsersUseCase getAllUsersUseCase;
  final UpdateUserUseCase updateUserUseCase;
  final DeleteUserUseCase deleteUserUseCase;

  AdminUserBloc({
    required this.getAllUsersUseCase,
    required this.updateUserUseCase,
    required this.deleteUserUseCase,
  }) : super(AdminUserInitial()) {
    on<LoadUsersEvent>(_onLoadUsers);
    on<UpdateUserEvent>(_onUpdateUser);
    on<DeleteUserEvent>(_onDeleteUser);
  }

  Future<void> _onLoadUsers(LoadUsersEvent event, Emitter<AdminUserState> emit) async {
    emit(AdminUserLoading());
    try {
      final users = await getAllUsersUseCase.execute();
      emit(AdminUserLoaded(users));
    } catch (e) {
      emit(AdminUserError(e.toString()));
    }
  }

  Future<void> _onUpdateUser(UpdateUserEvent event, Emitter<AdminUserState> emit) async {
    try {
      await updateUserUseCase.execute(event.user);
      add(LoadUsersEvent());
      emit(const AdminUserOperationSuccess('User updated successfully'));
    } catch (e) {
      emit(AdminUserError(e.toString()));
    }
  }

  Future<void> _onDeleteUser(DeleteUserEvent event, Emitter<AdminUserState> emit) async {
    try {
      await deleteUserUseCase.execute(event.userId);
      add(LoadUsersEvent());
      emit(const AdminUserOperationSuccess('User deleted successfully'));
    } catch (e) {
      emit(AdminUserError(e.toString()));
    }
  }
}
