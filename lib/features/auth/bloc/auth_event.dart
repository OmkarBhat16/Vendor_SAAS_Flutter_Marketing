part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class AuthLoginButtonClickedEvent extends AuthEvent {
  final String username;
  final String password;

  AuthLoginButtonClickedEvent({required this.username, required this.password});
}

class AuthLogoutButtonClickedEvent extends AuthEvent {}

class AuthCheckLoginStatusEvent extends AuthEvent {}
