import 'package:equatable/equatable.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';

abstract class SeatingPlanState extends Equatable {
  const SeatingPlanState();

  @override
  List<Object?> get props => [];
}

class SeatingPlanInitial extends SeatingPlanState {}

class SeatingPlanLoading extends SeatingPlanState {}

class SeatingPlanTablesLoaded extends SeatingPlanState {
  final List<SeatingPlanTableEntity> tables;

  const SeatingPlanTablesLoaded({required this.tables});

  @override
  List<Object?> get props => [tables];
}

class SeatingPlanZonesLoaded extends SeatingPlanState {
  final List<SeatingPlanZoneEntity> zones;

  const SeatingPlanZonesLoaded({required this.zones});

  @override
  List<Object?> get props => [zones];
}

class SeatingPlanFloorsLoaded extends SeatingPlanState {
  final List<SeatingPlanFloorEntity> floors;

  const SeatingPlanFloorsLoaded({required this.floors});

  @override
  List<Object?> get props => [floors];
}

class SeatingPlanDeleteSuccess extends SeatingPlanState {
  final String message;

  const SeatingPlanDeleteSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class SeatingPlanError extends SeatingPlanState {
  final String message;

  const SeatingPlanError({required this.message});

  @override
  List<Object?> get props => [message];
}

class SeatingPlanTableUpdateSuccess extends SeatingPlanState {
  final String message;

  const SeatingPlanTableUpdateSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class SeatingPlanTableFormDataLoaded extends SeatingPlanState {
  final SeatingPlanTableFormDataEntity formData;

  const SeatingPlanTableFormDataLoaded({required this.formData});

  @override
  List<Object?> get props => [formData];
}

class SeatingPlanMergesLoaded extends SeatingPlanState {
  final List<SeatingPlanMergeEntity> merges;

  const SeatingPlanMergesLoaded({required this.merges});

  @override
  List<Object?> get props => [merges];
}

class SeatingPlanZoneActionSuccess extends SeatingPlanState {
  final String message;

  const SeatingPlanZoneActionSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class SeatingPlanZoneFormDataLoaded extends SeatingPlanState {
  final SeatingPlanTableFormDataEntity formData;

  const SeatingPlanZoneFormDataLoaded({required this.formData});

  @override
  List<Object?> get props => [formData];
}

class SeatingPlanFloorActionSuccess extends SeatingPlanState {
  final String message;

  const SeatingPlanFloorActionSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class SeatingPlanFloorFormDataLoaded extends SeatingPlanState {
  final SeatingPlanTableFormDataEntity formData;

  const SeatingPlanFloorFormDataLoaded({required this.formData});

  @override
  List<Object?> get props => [formData];
}

class SeatingPlanTableActionSuccess extends SeatingPlanState {
  final String message;

  const SeatingPlanTableActionSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}
