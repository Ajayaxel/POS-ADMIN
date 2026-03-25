import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_tables_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_zones_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_floors_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_table_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_zone_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_floor_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/update_seating_plan_table_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_table_form_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_merges_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/delete_seating_plan_merge_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/create_seating_plan_zone_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/update_seating_plan_zone_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_zone_form_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/create_seating_plan_floor_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/update_seating_plan_floor_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_floor_form_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/create_seating_plan_table_usecase.dart';
import 'seating_plan_event.dart';
import 'seating_plan_state.dart';

class SeatingPlanBloc extends Bloc<SeatingPlanEvent, SeatingPlanState> {
  final GetSeatingPlanTablesUseCase getSeatingPlanTablesUseCase;
  final GetSeatingPlanZonesUseCase getSeatingPlanZonesUseCase;
  final GetSeatingPlanFloorsUseCase getSeatingPlanFloorsUseCase;
  final DeleteSeatingPlanTableUseCase deleteSeatingPlanTableUseCase;
  final DeleteSeatingPlanZoneUseCase deleteSeatingPlanZoneUseCase;
  final DeleteSeatingPlanFloorUseCase deleteSeatingPlanFloorUseCase;
  final UpdateSeatingPlanTableUseCase updateSeatingPlanTableUseCase;
  final GetSeatingPlanTableFormDataUseCase getSeatingPlanTableFormDataUseCase;
  final GetSeatingPlanMergesUseCase getSeatingPlanMergesUseCase;
  final DeleteSeatingPlanMergeUseCase deleteSeatingPlanMergeUseCase;
  final CreateSeatingPlanZoneUseCase createSeatingPlanZoneUseCase;
  final UpdateSeatingPlanZoneUseCase updateSeatingPlanZoneUseCase;
  final GetSeatingPlanZoneFormDataUseCase getSeatingPlanZoneFormDataUseCase;
  final CreateSeatingPlanFloorUseCase createSeatingPlanFloorUseCase;
  final UpdateSeatingPlanFloorUseCase updateSeatingPlanFloorUseCase;
  final GetSeatingPlanFloorFormDataUseCase getSeatingPlanFloorFormDataUseCase;
  final CreateSeatingPlanTableUseCase createSeatingPlanTableUseCase;

  SeatingPlanBloc({
    required this.getSeatingPlanTablesUseCase,
    required this.getSeatingPlanZonesUseCase,
    required this.getSeatingPlanFloorsUseCase,
    required this.deleteSeatingPlanTableUseCase,
    required this.deleteSeatingPlanZoneUseCase,
    required this.deleteSeatingPlanFloorUseCase,
    required this.updateSeatingPlanTableUseCase,
    required this.getSeatingPlanTableFormDataUseCase,
    required this.getSeatingPlanMergesUseCase,
    required this.deleteSeatingPlanMergeUseCase,
    required this.createSeatingPlanZoneUseCase,
    required this.updateSeatingPlanZoneUseCase,
    required this.getSeatingPlanZoneFormDataUseCase,
    required this.createSeatingPlanFloorUseCase,
    required this.updateSeatingPlanFloorUseCase,
    required this.getSeatingPlanFloorFormDataUseCase,
    required this.createSeatingPlanTableUseCase,
  }) : super(SeatingPlanInitial()) {
    on<GetSeatingPlanTablesRequested>(_onGetSeatingPlanTablesRequested);
    on<GetSeatingPlanZonesRequested>(_onGetSeatingPlanZonesRequested);
    on<GetSeatingPlanFloorsRequested>(_onGetSeatingPlanFloorsRequested);
    on<DeleteSeatingPlanTableRequested>(_onDeleteSeatingPlanTableRequested);
    on<DeleteSeatingPlanZoneRequested>(_onDeleteSeatingPlanZoneRequested);
    on<DeleteSeatingPlanFloorRequested>(_onDeleteSeatingPlanFloorRequested);
    on<UpdateSeatingPlanTableRequested>(_onUpdateSeatingPlanTableRequested);
    on<GetSeatingPlanTableFormDataRequested>(
      _onGetSeatingPlanTableFormDataRequested,
    );
    on<GetSeatingPlanMergesRequested>(_onGetSeatingPlanMergesRequested);
    on<DeleteSeatingPlanMergeRequested>(_onDeleteSeatingPlanMergeRequested);
    on<CreateSeatingPlanZoneRequested>(_onCreateSeatingPlanZoneRequested);
    on<UpdateSeatingPlanZoneRequested>(_onUpdateSeatingPlanZoneRequested);
    on<GetSeatingPlanZoneFormDataRequested>(
      _onGetSeatingPlanZoneFormDataRequested,
    );
    on<CreateSeatingPlanFloorRequested>(_onCreateSeatingPlanFloorRequested);
    on<UpdateSeatingPlanFloorRequested>(_onUpdateSeatingPlanFloorRequested);
    on<GetSeatingPlanFloorFormDataRequested>(
      _onGetSeatingPlanFloorFormDataRequested,
    );
    on<CreateSeatingPlanTableRequested>(_onCreateSeatingPlanTableRequested);
  }

  Future<void> _onGetSeatingPlanTablesRequested(
    GetSeatingPlanTablesRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      final tables = await getSeatingPlanTablesUseCase.execute(
        uniqueId: event.uniqueId,
      );
      emit(SeatingPlanTablesLoaded(tables: tables));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onGetSeatingPlanZonesRequested(
    GetSeatingPlanZonesRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      final zones = await getSeatingPlanZonesUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(SeatingPlanZonesLoaded(zones: zones));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onGetSeatingPlanFloorsRequested(
    GetSeatingPlanFloorsRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      final floors = await getSeatingPlanFloorsUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(SeatingPlanFloorsLoaded(floors: floors));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onDeleteSeatingPlanTableRequested(
    DeleteSeatingPlanTableRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    final currentState = state;
    try {
      await deleteSeatingPlanTableUseCase.call(
        uniqueId: event.uniqueId,
        tableId: event.tableId,
      );
      emit(
        const SeatingPlanDeleteSuccess(message: 'Table deleted successfully'),
      );

      if (currentState is SeatingPlanTablesLoaded) {
        final updatedTables = currentState.tables
            .where((table) => table.id != event.tableId)
            .toList();
        emit(SeatingPlanTablesLoaded(tables: updatedTables));
      }
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
      if (currentState is SeatingPlanTablesLoaded) {
        emit(currentState);
      }
    }
  }

  Future<void> _onDeleteSeatingPlanZoneRequested(
    DeleteSeatingPlanZoneRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    final currentState = state;
    try {
      await deleteSeatingPlanZoneUseCase.call(
        uniqueId: event.uniqueId,
        zoneId: event.zoneId,
      );
      emit(
        const SeatingPlanDeleteSuccess(message: 'Zone deleted successfully'),
      );

      if (currentState is SeatingPlanZonesLoaded) {
        final updatedZones = currentState.zones
            .where((zone) => zone.id != event.zoneId)
            .toList();
        emit(SeatingPlanZonesLoaded(zones: updatedZones));
      }
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
      if (currentState is SeatingPlanZonesLoaded) {
        emit(currentState);
      }
    }
  }

  Future<void> _onDeleteSeatingPlanFloorRequested(
    DeleteSeatingPlanFloorRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    final currentState = state;
    try {
      await deleteSeatingPlanFloorUseCase.call(
        uniqueId: event.uniqueId,
        floorId: event.floorId,
      );
      emit(
        const SeatingPlanDeleteSuccess(message: 'Floor deleted successfully'),
      );

      if (currentState is SeatingPlanFloorsLoaded) {
        final updatedFloors = currentState.floors
            .where((floor) => floor.id != event.floorId)
            .toList();
        emit(SeatingPlanFloorsLoaded(floors: updatedFloors));
      }
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
      if (currentState is SeatingPlanFloorsLoaded) {
        emit(currentState);
      }
    }
  }

  Future<void> _onUpdateSeatingPlanTableRequested(
    UpdateSeatingPlanTableRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    final currentState = state;
    try {
      await updateSeatingPlanTableUseCase.call(
        uniqueId: event.uniqueId,
        tableId: event.tableId,
        data: event.data,
      );
      emit(
        const SeatingPlanTableUpdateSuccess(
          message: 'Table updated successfully',
        ),
      );

      // Optionally refresh the list
      add(GetSeatingPlanTablesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
      if (currentState is SeatingPlanTablesLoaded) {
        emit(currentState);
      }
    }
  }

  Future<void> _onGetSeatingPlanTableFormDataRequested(
    GetSeatingPlanTableFormDataRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      final formData = await getSeatingPlanTableFormDataUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(SeatingPlanTableFormDataLoaded(formData: formData));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onGetSeatingPlanMergesRequested(
    GetSeatingPlanMergesRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      final merges = await getSeatingPlanMergesUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(SeatingPlanMergesLoaded(merges: merges));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onDeleteSeatingPlanMergeRequested(
    DeleteSeatingPlanMergeRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    final currentState = state;
    await deleteSeatingPlanMergeUseCase.call(
      uniqueId: event.uniqueId,
      mergeId: event.mergeId,
    );

    try {
      if (currentState is SeatingPlanMergesLoaded) {
        final updatedMerges = currentState.merges
            .where((merge) => merge.id != event.mergeId)
            .toList();
        emit(SeatingPlanMergesLoaded(merges: updatedMerges));
      }
      emit(
        const SeatingPlanDeleteSuccess(message: 'Merge deleted successfully'),
      );
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onCreateSeatingPlanZoneRequested(
    CreateSeatingPlanZoneRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      await createSeatingPlanZoneUseCase.execute(
        uniqueId: event.uniqueId,
        data: event.data,
      );
      emit(
        const SeatingPlanZoneActionSuccess(
          message: 'Zone created successfully',
        ),
      );
      add(GetSeatingPlanZonesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onUpdateSeatingPlanZoneRequested(
    UpdateSeatingPlanZoneRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      await updateSeatingPlanZoneUseCase.execute(
        uniqueId: event.uniqueId,
        zoneId: event.zoneId,
        data: event.data,
      );
      emit(
        const SeatingPlanZoneActionSuccess(
          message: 'Zone updated successfully',
        ),
      );
      add(GetSeatingPlanZonesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onGetSeatingPlanZoneFormDataRequested(
    GetSeatingPlanZoneFormDataRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      final formData = await getSeatingPlanZoneFormDataUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(SeatingPlanZoneFormDataLoaded(formData: formData));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onCreateSeatingPlanFloorRequested(
    CreateSeatingPlanFloorRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      await createSeatingPlanFloorUseCase.execute(
        uniqueId: event.uniqueId,
        data: event.data,
      );
      emit(
        const SeatingPlanFloorActionSuccess(
          message: 'Floor created successfully',
        ),
      );
      add(GetSeatingPlanFloorsRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onUpdateSeatingPlanFloorRequested(
    UpdateSeatingPlanFloorRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      await updateSeatingPlanFloorUseCase.execute(
        uniqueId: event.uniqueId,
        floorId: event.floorId,
        data: event.data,
      );
      emit(
        const SeatingPlanFloorActionSuccess(
          message: 'Floor updated successfully',
        ),
      );
      add(GetSeatingPlanFloorsRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onGetSeatingPlanFloorFormDataRequested(
    GetSeatingPlanFloorFormDataRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      final formData = await getSeatingPlanFloorFormDataUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(SeatingPlanFloorFormDataLoaded(formData: formData));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }

  Future<void> _onCreateSeatingPlanTableRequested(
    CreateSeatingPlanTableRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(SeatingPlanLoading());
    try {
      await createSeatingPlanTableUseCase.execute(
        uniqueId: event.uniqueId,
        data: event.data,
      );
      emit(
        const SeatingPlanTableActionSuccess(
          message: 'Table created successfully',
        ),
      );
      add(GetSeatingPlanTablesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(SeatingPlanError(message: e.toString()));
    }
  }
}
