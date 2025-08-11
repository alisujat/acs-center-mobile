import 'package:blog_app/features/users/data/model/user_model.dart';
import 'package:blog_app/features/users/domain/usecases/create_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final CreateUserUseCase _createUser;
  UserBloc({required CreateUserUseCase createUser})
      : _createUser = createUser,
        super(UserInitial()) {
    on<CreateUser>((event, emit) async {
      emit(UserLoading());
      try {
        final response = await _createUser(UserParams(
            event.name,
            event.email,
            event.phone,
            event.profile ?? '',
            event.isActive,
            event.role,
            event.about));
        return response.fold(
            (l) => emit(UserFailure(l.message)), (r) => emit(UserSuccess(r)));
      } catch (e) {
        emit(UserFailure('Something went wrong'));
      }
    });
  }
}
