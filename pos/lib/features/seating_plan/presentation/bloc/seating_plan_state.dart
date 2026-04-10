import 'package:equatable/equatable.dart';
import 'package:pos/features/seating_plan/domain/entities/seating_plan_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_general_data_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_category_item_entity.dart';
import 'package:pos/features/seating_plan/domain/entities/pos_order_list_entity.dart';

enum SeatingPlanStatus { initial, loading, loaded, error, actionSuccess }

class SeatingPlanState extends Equatable {
  final SeatingPlanStatus status;
  final List<SeatingPlanTableEntity> tables;
  final SeatingPlanTableFormDataEntity? formData;
  final List<SeatingPlanZoneEntity> zones;
  final List<SeatingPlanFloorEntity> floors;
  final List<SeatingPlanMergeEntity> merges;
  final PosGeneralDataEntity? generalData;
  final List<PosCategoryWithItemsEntity> posCategories;
  final PosOrderListEntity? posOrders;
  final String? message;

  const SeatingPlanState({
    this.status = SeatingPlanStatus.initial,
    this.tables = const [],
    this.formData,
    this.zones = const [],
    this.floors = const [],
    this.merges = const [],
    this.generalData,
    this.posCategories = const [],
    this.posOrders,
    this.message,
  });

  SeatingPlanState copyWith({
    SeatingPlanStatus? status,
    List<SeatingPlanTableEntity>? tables,
    SeatingPlanTableFormDataEntity? formData,
    List<SeatingPlanZoneEntity>? zones,
    List<SeatingPlanFloorEntity>? floors,
    List<SeatingPlanMergeEntity>? merges,
    PosGeneralDataEntity? generalData,
    List<PosCategoryWithItemsEntity>? posCategories,
    PosOrderListEntity? posOrders,
    String? message,
  }) {
    return SeatingPlanState(
      status: status ?? this.status,
      tables: tables ?? this.tables,
      formData: formData ?? this.formData,
      zones: zones ?? this.zones,
      floors: floors ?? this.floors,
      merges: merges ?? this.merges,
      generalData: generalData ?? this.generalData,
      posCategories: posCategories ?? this.posCategories,
      posOrders: posOrders ?? this.posOrders,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [
    status,
    tables,
    formData,
    zones,
    floors,
    merges,
    generalData,
    posCategories,
    posOrders,
    message,
  ];
}
