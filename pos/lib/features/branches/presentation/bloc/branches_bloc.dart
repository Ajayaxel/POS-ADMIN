import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/branches/domain/usecases/delete_branch_usecase.dart';
import 'package:pos/features/branches/domain/usecases/get_admin_branches_usecase.dart';
import 'package:pos/features/branches/domain/usecases/get_branch_form_data_usecase.dart';
import 'package:pos/features/branches/domain/usecases/create_branch_usecase.dart';
import 'package:pos/features/branches/domain/usecases/update_branch_usecase.dart';
import 'package:pos/features/branches/presentation/bloc/branches_event.dart';
import 'package:pos/features/branches/presentation/bloc/branches_state.dart';

class BranchesBloc extends Bloc<BranchesEvent, BranchesState> {
  final GetAdminBranchesUseCase getBranchesUseCase;
  final DeleteBranchUseCase deleteBranchUseCase;
  final GetBranchFormDataUseCase getBranchFormDataUseCase;
  final CreateBranchUseCase createBranchUseCase;
  final UpdateBranchUseCase updateBranchUseCase;

  BranchesBloc({
    required this.getBranchesUseCase,
    required this.deleteBranchUseCase,
    required this.getBranchFormDataUseCase,
    required this.createBranchUseCase,
    required this.updateBranchUseCase,
  }) : super(BranchesInitial()) {
    on<GetBranchesRequested>(_onGetBranchesRequested);
    on<DeleteBranchRequested>(_onDeleteBranchRequested);
    on<GetBranchFormDataRequested>(_onGetBranchFormDataRequested);
    on<CreateBranchRequested>(_onCreateBranchRequested);
    on<UpdateBranchRequested>(_onUpdateBranchRequested);
  }

  Future<void> _onGetBranchesRequested(
    GetBranchesRequested event,
    Emitter<BranchesState> emit,
  ) async {
    emit(BranchesLoading());

    final result = await getBranchesUseCase(event.uniqueId);

    result.fold((failure) => emit(BranchesError(failure.message)), (branches) {
      final currentLoadedState = state is BranchesLoaded
          ? state as BranchesLoaded
          : null;
      if (currentLoadedState != null) {
        emit(currentLoadedState.copyWith(branches: branches));
      } else {
        emit(BranchesLoaded(branches: branches));
      }
    });
  }

  Future<void> _onDeleteBranchRequested(
    DeleteBranchRequested event,
    Emitter<BranchesState> emit,
  ) async {
    emit(BranchDeleteLoading());

    final result = await deleteBranchUseCase(event.uniqueId, event.branchId);

    result.fold(
      (failure) => emit(BranchDeleteError(failure.message)),
      (_) => emit(BranchDeleteSuccess()),
    );
  }

  Future<void> _onGetBranchFormDataRequested(
    GetBranchFormDataRequested event,
    Emitter<BranchesState> emit,
  ) async {
    final currentLoadedState = state is BranchesLoaded
        ? state as BranchesLoaded
        : null;
    emit(BranchesLoading());

    final result = await getBranchFormDataUseCase(event.uniqueId);

    result.fold((failure) => emit(BranchesError(failure.message)), (formData) {
      if (currentLoadedState != null) {
        emit(currentLoadedState.copyWith(formData: formData));
      } else {
        emit(BranchesLoaded(formData: formData));
      }
    });
  }

  Future<void> _onCreateBranchRequested(
    CreateBranchRequested event,
    Emitter<BranchesState> emit,
  ) async {
    emit(BranchesLoading());

    final result = await createBranchUseCase(event.uniqueId, event.params);

    result.fold(
      (failure) => emit(BranchesError(failure.message)),
      (_) => emit(const BranchesActionSuccess('Branch created successfully')),
    );
  }

  Future<void> _onUpdateBranchRequested(
    UpdateBranchRequested event,
    Emitter<BranchesState> emit,
  ) async {
    emit(BranchesLoading());

    final result = await updateBranchUseCase(
      event.uniqueId,
      event.branchId,
      event.params,
    );

    result.fold(
      (failure) => emit(BranchesError(failure.message)),
      (_) => emit(const BranchesActionSuccess('Branch updated successfully')),
    );
  }
}
