import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<ShowPassword>(_showPassword);

  }

  final emailTextEditingController = TextEditingController();
  final passwordTextEditingController = TextEditingController();

  Future<void> _onLoginRequested(
      AuthLoginRequested event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoading());
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      // Example success
      if (event.email == "test@example.com" && event.password == "123456") {
        emit(AuthSuccess(userId: "user_001"));
      } else {
        emit(const AuthFailure(error: "Invalid email or password"));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  void _showPassword(ShowPassword event,Emitter<AuthState> emit,){
    // emit(AuthInitial)
  }

}
