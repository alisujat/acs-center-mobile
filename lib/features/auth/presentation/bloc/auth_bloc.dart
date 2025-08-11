import 'package:blog_app/features/auth/domain/use_cases/sign_in_email.dart';
import 'package:blog_app/features/auth/domain/use_cases/sign_out.dart';
import 'package:blog_app/features/auth/domain/use_cases/sign_up.dart';
import 'package:blog_app/features/auth/domain/use_cases/sing_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserSignIn _userSignIn;
  final UserSignInWithGoogle _google;
  final UserSignOut _signOut;
  AuthBloc(
      {required UserSignUp userSignUp,
      required UserSignIn userSignIn,
      required UserSignInWithGoogle google,
      required UserSignOut signOut})
      : _userSignUp = userSignUp,
        _userSignIn = userSignIn,
        _google = google,
        _signOut = signOut,
        super(AuthInitial()) {
    on<AuthSignUp>((event, emit) async {
      emit(AuthLoading());
      try {
        final response =
            await _userSignUp(SignUpParams(event.email, event.password));
        return response.fold(
            (l) => emit(AuthFailure(l.message)), (r) => emit(AuthSuccess(r)));
      } catch (e) {
        emit(AuthFailure('Something went wrong'));
      }
    });

// Login Bloc
    on<AuthSignIn>((event, emit) async {
      emit(AuthLoading());
      try {
        final response =
            await _userSignIn(SignInParams(event.email, event.password));
        response.fold(
          (l) => emit(AuthFailure(l.message)),
          (r) {
            emit(AuthSuccess('Success')); // Or pass user/email if needed
          },
        );
      } catch (e) {
        emit(AuthFailure('Something went wrong'));
      }
    });

// Login Bloc
    on<AuthSignInGoogle>((event, emit) async {
      emit(AuthLoading());
      try {
        final response = await _google({});
        response.fold(
          (l) => emit(AuthFailure(l.message)),
          (r) {
            emit(AuthSuccess('Success')); // Or pass user/email if needed
          },
        );
      } catch (e) {
        emit(AuthFailure('Something went wrong'));
      }
    });

    // Sign Out Bloc
    on<AuthSignOut>((event, emit) async {
      emit(AuthLoading());
      try {
        final response = await _signOut({});
        response.fold(
          (l) => emit(AuthFailure(l.message)),
          (r) {
            emit(AuthSuccess(r)); // Or pass user/email if needed
          },
        );
      } catch (e) {
        emit(AuthFailure('Something went wrong'));
      }
    });
  }
}
