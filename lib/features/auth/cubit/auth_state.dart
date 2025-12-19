import 'package:book_shoppy/features/auth/models/user/user.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final User user;

  AuthSuccess({required this.user});
}

class AuthError extends AuthState {
  final String errorMessage;

  AuthError({required this.errorMessage});
}
