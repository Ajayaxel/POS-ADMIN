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
import 'package:pos/features/seating_plan/domain/usecases/get_seating_plan_tables_by_branch_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_pos_general_data_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_pos_categories_with_items_usecase.dart';
import 'package:pos/features/seating_plan/domain/usecases/get_pos_orders_by_branch_usecase.dart';

import 'seating_plan_event.dart';
import 'seating_plan_state.dart';

class SeatingPlanBloc extends Bloc<SeatingPlanEvent, SeatingPlanState> {
  final GetSeatingPlanTablesUseCase getSeatingPlanTablesUseCase;
  final GetSeatingPlanTablesByBranchUseCase getSeatingPlanTablesByBranchUseCase;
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
  final GetPosGeneralDataUseCase getPosGeneralDataUseCase;
  final GetPosCategoriesWithItemsUseCase getPosCategoriesWithItemsUseCase;
  final GetPosOrdersByBranchUseCase getPosOrdersByBranchUseCase;

  SeatingPlanBloc({
    required this.getSeatingPlanTablesUseCase,
    required this.getSeatingPlanTablesByBranchUseCase,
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
    required this.getPosGeneralDataUseCase,
    required this.getPosCategoriesWithItemsUseCase,
    required this.getPosOrdersByBranchUseCase,
  }) : super(const SeatingPlanState()) {
    on<GetSeatingPlanTablesRequested>(_onGetSeatingPlanTablesRequested);
    on<GetSeatingPlanTablesByBranchRequested>(
      _onGetSeatingPlanTablesByBranchRequested,
    );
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
    on<GetPosGeneralDataRequested>(_onGetPosGeneralDataRequested);
    on<GetPosCategoriesWithItemsRequested>(
      _onGetPosCategoriesWithItemsRequested,
    );
    on<GetPosOrdersByBranchRequested>(_onGetPosOrdersByBranchRequested);
  }

  Future<void> _onGetSeatingPlanTablesByBranchRequested(
    GetSeatingPlanTablesByBranchRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      final tables = await getSeatingPlanTablesByBranchUseCase.execute(
        uniqueId: event.uniqueId,
        branchId: event.branchId,
      );
      final formData = await getSeatingPlanTableFormDataUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.loaded,
          tables: tables,
          formData: formData,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onGetSeatingPlanTablesRequested(
    GetSeatingPlanTablesRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      final tables = await getSeatingPlanTablesUseCase.execute(
        uniqueId: event.uniqueId,
      );
      final formData = await getSeatingPlanTableFormDataUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.loaded,
          tables: tables,
          formData: formData,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onGetSeatingPlanZonesRequested(
    GetSeatingPlanZonesRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      final zones = await getSeatingPlanZonesUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(state.copyWith(status: SeatingPlanStatus.loaded, zones: zones));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onGetSeatingPlanFloorsRequested(
    GetSeatingPlanFloorsRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      final floors = await getSeatingPlanFloorsUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(state.copyWith(status: SeatingPlanStatus.loaded, floors: floors));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onDeleteSeatingPlanTableRequested(
    DeleteSeatingPlanTableRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      await deleteSeatingPlanTableUseCase.call(
        uniqueId: event.uniqueId,
        tableId: event.tableId,
      );

      final updatedTables = state.tables
          .where((table) => table.id != event.tableId)
          .toList();

      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Table deleted successfully',
          tables: updatedTables,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onDeleteSeatingPlanZoneRequested(
    DeleteSeatingPlanZoneRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      await deleteSeatingPlanZoneUseCase.call(
        uniqueId: event.uniqueId,
        zoneId: event.zoneId,
      );

      final updatedZones = state.zones
          .where((zone) => zone.id != event.zoneId)
          .toList();

      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Zone deleted successfully',
          zones: updatedZones,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onDeleteSeatingPlanFloorRequested(
    DeleteSeatingPlanFloorRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      await deleteSeatingPlanFloorUseCase.call(
        uniqueId: event.uniqueId,
        floorId: event.floorId,
      );

      final updatedFloors = state.floors
          .where((floor) => floor.id != event.floorId)
          .toList();

      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Floor deleted successfully',
          floors: updatedFloors,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onUpdateSeatingPlanTableRequested(
    UpdateSeatingPlanTableRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      await updateSeatingPlanTableUseCase.call(
        uniqueId: event.uniqueId,
        tableId: event.tableId,
        data: event.data,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Table updated successfully',
        ),
      );
      add(GetSeatingPlanTablesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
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
      emit(
        state.copyWith(status: SeatingPlanStatus.loaded, formData: formData),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onGetSeatingPlanMergesRequested(
    GetSeatingPlanMergesRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      final merges = await getSeatingPlanMergesUseCase.call(
        uniqueId: event.uniqueId,
      );
      emit(state.copyWith(status: SeatingPlanStatus.loaded, merges: merges));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onDeleteSeatingPlanMergeRequested(
    DeleteSeatingPlanMergeRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      await deleteSeatingPlanMergeUseCase.call(
        uniqueId: event.uniqueId,
        mergeId: event.mergeId,
      );

      final updatedMerges = state.merges
          .where((merge) => merge.id != event.mergeId)
          .toList();

      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Merge deleted successfully',
          merges: updatedMerges,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onCreateSeatingPlanZoneRequested(
    CreateSeatingPlanZoneRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      await createSeatingPlanZoneUseCase.execute(
        uniqueId: event.uniqueId,
        data: event.data,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Zone created successfully',
        ),
      );
      add(GetSeatingPlanZonesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onUpdateSeatingPlanZoneRequested(
    UpdateSeatingPlanZoneRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      await updateSeatingPlanZoneUseCase.execute(
        uniqueId: event.uniqueId,
        zoneId: event.zoneId,
        data: event.data,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Zone updated successfully',
        ),
      );
      add(GetSeatingPlanZonesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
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
      emit(
        state.copyWith(status: SeatingPlanStatus.loaded, formData: formData),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onCreateSeatingPlanFloorRequested(
    CreateSeatingPlanFloorRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      await createSeatingPlanFloorUseCase.execute(
        uniqueId: event.uniqueId,
        data: event.data,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Floor created successfully',
        ),
      );
      add(GetSeatingPlanFloorsRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onUpdateSeatingPlanFloorRequested(
    UpdateSeatingPlanFloorRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      await updateSeatingPlanFloorUseCase.execute(
        uniqueId: event.uniqueId,
        floorId: event.floorId,
        data: event.data,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Floor updated successfully',
        ),
      );
      add(GetSeatingPlanFloorsRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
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
      emit(
        state.copyWith(status: SeatingPlanStatus.loaded, formData: formData),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onCreateSeatingPlanTableRequested(
    CreateSeatingPlanTableRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      await createSeatingPlanTableUseCase.execute(
        uniqueId: event.uniqueId,
        data: event.data,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.actionSuccess,
          message: 'Table created successfully',
        ),
      );
      add(GetSeatingPlanTablesRequested(uniqueId: event.uniqueId));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onGetPosGeneralDataRequested(
    GetPosGeneralDataRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    try {
      final generalData = await getPosGeneralDataUseCase.call(
        uniqueId: event.uniqueId,
        branchId: event.branchId,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.loaded,
          generalData: generalData,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onGetPosCategoriesWithItemsRequested(
    GetPosCategoriesWithItemsRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      final categories = await getPosCategoriesWithItemsUseCase.call(
        uniqueId: event.uniqueId,
        menuId: event.menuId,
      );
      emit(
        state.copyWith(
          status: SeatingPlanStatus.loaded,
          posCategories: categories,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }

  Future<void> _onGetPosOrdersByBranchRequested(
    GetPosOrdersByBranchRequested event,
    Emitter<SeatingPlanState> emit,
  ) async {
    emit(state.copyWith(status: SeatingPlanStatus.loading));
    try {
      final orders = await getPosOrdersByBranchUseCase.call(
        uniqueId: event.uniqueId,
        branchId: event.branchId,
      );
      emit(state.copyWith(status: SeatingPlanStatus.loaded, posOrders: orders));
    } catch (e) {
      emit(
        state.copyWith(status: SeatingPlanStatus.error, message: e.toString()),
      );
    }
  }
}
