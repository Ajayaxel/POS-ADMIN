import 'package:equatable/equatable.dart';
import 'package:pos/features/branches/domain/entities/branch_entity.dart';
import 'package:pos/features/branches/domain/entities/branch_form_data_entity.dart';

abstract class BranchesState extends Equatable {
  const BranchesState();

  @override
  List<Object?> get props => [];
}

class BranchesInitial extends BranchesState {}

class BranchesLoading extends BranchesState {}

class BranchesLoaded extends BranchesState {
  final List<BranchEntity>? branches;
  final BranchFormDataEntity? formData;

  const BranchesLoaded({this.branches, this.formData});

  BranchesLoaded copyWith({
    List<BranchEntity>? branches,
    BranchFormDataEntity? formData,
  }) {
    return BranchesLoaded(
      branches: branches ?? this.branches,
      formData: formData ?? this.formData,
    );
  }

  @override
  List<Object?> get props => [branches, formData];
}

class BranchesError extends BranchesState {
  final String message;

  const BranchesError(this.message);

  @override
  List<Object?> get props => [message];
}

class BranchDeleteLoading extends BranchesState {}

class BranchDeleteSuccess extends BranchesState {}

class BranchDeleteError extends BranchesState {
  final String message;

  const BranchDeleteError(this.message);

  @override
  List<Object?> get props => [message];
}

class BranchesActionSuccess extends BranchesState {
  final String message;
  const BranchesActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
