import 'package:equatable/equatable.dart';

abstract class PosEvent extends Equatable {
  const PosEvent();

  @override
  List<Object?> get props => [];
}

class GetRegisters extends PosEvent {
  final String uniqueId;

  const GetRegisters(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class GetRegisterFormData extends PosEvent {
  final String uniqueId;

  const GetRegisterFormData(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class GetSessionFormData extends PosEvent {
  final String uniqueId;

  const GetSessionFormData(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class CreateRegister extends PosEvent {
  final String uniqueId;
  final Map<String, dynamic> data;

  const CreateRegister(this.uniqueId, this.data);

  @override
  List<Object?> get props => [uniqueId, data];
}

class UpdateRegister extends PosEvent {
  final String uniqueId;
  final int registerId;
  final Map<String, dynamic> data;

  const UpdateRegister(this.uniqueId, this.registerId, this.data);

  @override
  List<Object?> get props => [uniqueId, registerId, data];
}

class DeleteRegister extends PosEvent {
  final String uniqueId;
  final int registerId;

  const DeleteRegister(this.uniqueId, this.registerId);

  @override
  List<Object?> get props => [uniqueId, registerId];
}

class GetSessions extends PosEvent {
  final String uniqueId;

  const GetSessions(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class CreateSession extends PosEvent {
  final String uniqueId;
  final Map<String, dynamic> data;

  const CreateSession(this.uniqueId, this.data);

  @override
  List<Object?> get props => [uniqueId, data];
}

class CloseSession extends PosEvent {
  final String uniqueId;
  final int sessionId;
  final Map<String, dynamic> data;

  const CloseSession(this.uniqueId, this.sessionId, this.data);

  @override
  List<Object?> get props => [uniqueId, sessionId, data];
}

class GetCashMovements extends PosEvent {
  final String uniqueId;

  const GetCashMovements(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class GetSessionDetails extends PosEvent {
  final String uniqueId;
  final int sessionId;

  const GetSessionDetails(this.uniqueId, this.sessionId);

  @override
  List<Object?> get props => [uniqueId, sessionId];
}
