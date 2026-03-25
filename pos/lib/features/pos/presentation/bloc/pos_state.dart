import 'package:equatable/equatable.dart';
import '../../domain/entities/register_entity.dart';
import '../../domain/entities/register_form_data_entity.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/entities/cash_movement_entity.dart';
import '../../domain/entities/session_detail_entity.dart';

abstract class PosState extends Equatable {
  const PosState();

  @override
  List<Object?> get props => [];
}

class PosInitial extends PosState {}

class PosLoading extends PosState {}

class PosActionLoading extends PosState {}

class PosLoaded extends PosState {
  final List<RegisterEntity> registers;

  const PosLoaded(this.registers);

  @override
  List<Object?> get props => [registers];
}

class RegisterFormDataLoaded extends PosState {
  final RegisterFormDataEntity formData;

  const RegisterFormDataLoaded(this.formData);

  @override
  List<Object?> get props => [formData];
}

class SessionFormDataLoaded extends PosState {
  final List<RegisterBranchEntity> branches;
  final List<RegisterEntity> registers;

  const SessionFormDataLoaded(this.branches, this.registers);

  @override
  List<Object?> get props => [branches, registers];
}

class PosError extends PosState {
  final String message;

  const PosError(this.message);

  @override
  List<Object?> get props => [message];
}

class RegisterCreated extends PosState {}

class RegisterUpdated extends PosState {}

class RegisterDeleted extends PosState {}

class SessionsLoaded extends PosState {
  final List<SessionEntity> sessions;

  const SessionsLoaded(this.sessions);

  @override
  List<Object?> get props => [sessions];
}

class SessionCreated extends PosState {}

class SessionClosed extends PosState {}

class CashMovementsLoaded extends PosState {
  final List<CashMovementEntity> cashMovements;

  const CashMovementsLoaded(this.cashMovements);

  @override
  List<Object?> get props => [cashMovements];
}

class SessionDetailsLoaded extends PosState {
  final SessionDetailEntity sessionDetail;

  const SessionDetailsLoaded(this.sessionDetail);

  @override
  List<Object?> get props => [sessionDetail];
}
