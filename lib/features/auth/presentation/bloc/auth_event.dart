import 'package:equatable/equatable.dart';

abstract class AuthEvent  {
  const AuthEvent();
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({required this.email, required this.password});
}

class ShowPassword extends AuthEvent{
}

