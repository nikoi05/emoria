part of 'auth_bloc_bloc.dart';

@immutable
sealed class AuthBlocState {
  const AuthBlocState();
}

final class AuthBlocInitial extends AuthBlocState {}

final class AuthLoading extends AuthBlocState {}

final class AuthSuccess extends AuthBlocState{
  final User u;
  const AuthSuccess(this.u);
}

final class AuthFailure extends AuthBlocState{
  final String message;
   const AuthFailure(this.message);
}