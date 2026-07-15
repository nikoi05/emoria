part of 'auth_bloc_bloc.dart';

@immutable
sealed class AuthBlocEvent {}

final class AuthGetCurrentUser extends AuthBlocEvent {}

final class AuthSignUp extends AuthBlocEvent {
  final String email;
  final String password;

  AuthSignUp({required this.email, required this.password});
}

final class AuthLogin extends AuthBlocEvent {
  final String email;
  final String password;

  AuthLogin({required this.email, required this.password});
}

final class AuthUpdateName extends AuthBlocEvent {
  final String name;

  AuthUpdateName({required this.name});
}

final class AuthLogout extends AuthBlocEvent {}
