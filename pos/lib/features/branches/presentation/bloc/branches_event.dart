import 'package:equatable/equatable.dart';
import 'package:pos/features/branches/domain/usecases/branch_params.dart';

abstract class BranchesEvent extends Equatable {
  const BranchesEvent();

  @override
  List<Object?> get props => [];
}

class GetBranchesRequested extends BranchesEvent {
  final String uniqueId;

  const GetBranchesRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class DeleteBranchRequested extends BranchesEvent {
  final String uniqueId;
  final String branchId;

  const DeleteBranchRequested({required this.uniqueId, required this.branchId});

  @override
  List<Object?> get props => [uniqueId, branchId];
}

class GetBranchFormDataRequested extends BranchesEvent {
  final String uniqueId;
  const GetBranchFormDataRequested(this.uniqueId);

  @override
  List<Object?> get props => [uniqueId];
}

class CreateBranchRequested extends BranchesEvent {
  final String uniqueId;
  final BranchParams params;
  const CreateBranchRequested({required this.uniqueId, required this.params});

  @override
  List<Object?> get props => [uniqueId, params];
}

class UpdateBranchRequested extends BranchesEvent {
  final String uniqueId;
  final int branchId;
  final BranchParams params;
  const UpdateBranchRequested({
    required this.uniqueId,
    required this.branchId,
    required this.params,
  });

  @override
  List<Object?> get props => [uniqueId, branchId, params];
}
