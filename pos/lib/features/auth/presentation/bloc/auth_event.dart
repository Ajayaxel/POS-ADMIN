import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FindOrganizationRequested extends AuthEvent {
  final String uniqueId;

  FindOrganizationRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class LoginRequested extends AuthEvent {
  final String uniqueId;
  final String email;
  final String password;

  LoginRequested({
    required this.uniqueId,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [uniqueId, email, password];
}

class AppStarted extends AuthEvent {}

class LogoutRequested extends AuthEvent {}
