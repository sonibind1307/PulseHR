import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;

  AuthBloc(this.loginUseCase) : super(AuthInitial()) {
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
        final LoginEntity result =
            await loginUseCase.call("admin", "admin@123");

        emit(AuthSuccess(userId: result.token));
      } else {
        emit(const AuthFailure(error: "Invalid email or password"));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  void _showPassword(
    ShowPassword event,
    Emitter<AuthState> emit,
  ) {
    // emit(AuthInitial)
  }
}
