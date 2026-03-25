import 'package:equatable/equatable.dart';
import 'package:pos/features/auth/domain/entities/organization_entity.dart';
import 'package:pos/features/auth/domain/entities/user_entity.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class FindOrganizationSuccess extends AuthState {
  final OrganizationEntity organization;

  FindOrganizationSuccess(this.organization);

  @override
  List<Object?> get props => [organization];
}

class LoginSuccess extends AuthState {
  final UserEntity user;
  final String uniqueId;

  LoginSuccess(this.user, this.uniqueId);

  @override
  List<Object?> get props => [user, uniqueId];
}

class AuthError extends AuthState {
  final String message;

  AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

class Authenticated extends AuthState {
  final String uniqueId;
  final String token;

  Authenticated({required this.uniqueId, required this.token});

  @override
  List<Object?> get props => [uniqueId, token];
}

class Unauthenticated extends AuthState {}
