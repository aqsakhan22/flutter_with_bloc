import 'package:examplewithbloc/user_bloc/user_event.dart';
import 'package:examplewithbloc/user_bloc/user_state.dart';
import 'package:examplewithbloc/user_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository repository;
gi
  UserBloc(this.repository) : super(UserInitial()) {
    on<FetchUsersEvent>((event, emit) async {
      emit(UserLoading());
      try {
        final users = await repository.fetchUsers();
        emit(UserLoaded(users));
      } catch (e) {
        emit(UserError(e.toString()));
      }
    });
  }
}
