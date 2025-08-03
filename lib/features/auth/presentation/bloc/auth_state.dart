import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  final bool isPasswordHidden;
  const AuthInitial({
    this.isPasswordHidden = true,
  });

  AuthInitial copyWith({
    bool? isPasswordHidden,
  }) {
    return AuthInitial(
      isPasswordHidden: isPasswordHidden ?? this.isPasswordHidden,
    );
  }

  @override
  List<Object?> get props => [isPasswordHidden];
}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String userId;

  const AuthSuccess({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class AuthFailure extends AuthState {
  final String error;

  const AuthFailure({required this.error});

  @override
  List<Object?> get props => [error];
}

