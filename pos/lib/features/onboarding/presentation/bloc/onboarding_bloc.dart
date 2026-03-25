import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/onboarding/domain/usecases/get_business_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_business_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_branch_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_menu_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_menu_items_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_menu_item_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/update_menu_item_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/delete_menu_item_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_onboarding_step_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_onboarding_step_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/get_payment_gateways_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/save_inventory_setup_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/is_onboarding_shown_usecase.dart';
import 'package:pos/features/onboarding/domain/usecases/set_onboarding_shown_usecase.dart';

import 'package:pos/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:pos/features/onboarding/presentation/bloc/onboarding_state.dart';
import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final GetBusinessSetupUseCase getBusinessSetupUseCase;
  final SaveBusinessSetupUseCase saveBusinessSetupUseCase;
  final SaveBranchSetupUseCase saveBranchSetupUseCase;
  final GetMenuSetupUseCase getMenuSetupUseCase;
  final GetMenuItemsUseCase getMenuItemsUseCase;
  final SaveMenuItemUseCase saveMenuItemUseCase;
  final UpdateMenuItemUseCase updateMenuItemUseCase;
  final DeleteMenuItemUseCase deleteMenuItemUseCase;
  final SaveOnboardingStepUseCase saveOnboardingStepUseCase;
  final GetOnboardingStepUseCase getOnboardingStepUseCase;
  final GetPaymentGatewaysUseCase getPaymentGatewaysUseCase;
  final SaveInventorySetupUseCase saveInventorySetupUseCase;
  final IsOnboardingShownUseCase isOnboardingShownUseCase;
  final SetOnboardingShownUseCase setOnboardingShownUseCase;

  OnboardingBloc({
    required this.getBusinessSetupUseCase,
    required this.saveBusinessSetupUseCase,
    required this.saveBranchSetupUseCase,
    required this.getMenuSetupUseCase,
    required this.getMenuItemsUseCase,
    required this.saveMenuItemUseCase,
    required this.updateMenuItemUseCase,
    required this.deleteMenuItemUseCase,
    required this.saveOnboardingStepUseCase,
    required this.getOnboardingStepUseCase,
    required this.getPaymentGatewaysUseCase,
    required this.saveInventorySetupUseCase,
    required this.isOnboardingShownUseCase,
    required this.setOnboardingShownUseCase,
  }) : super(OnboardingInitial()) {
    on<GetBusinessSetupRequested>(_onGetBusinessSetupRequested);
    on<SaveBusinessSetupRequested>(_onSaveBusinessSetupRequested);
    on<SaveBranchSetupRequested>(_onSaveBranchSetupRequested);
    on<GetMenuSetupRequested>(_onGetMenuSetupRequested);
    on<GetMenuItemsRequested>(_onGetMenuItemsRequested);
    on<SaveMenuItemRequested>(_onSaveMenuItemRequested);
    on<UpdateMenuItemRequested>(_onUpdateMenuItemRequested);
    on<DeleteMenuItemRequested>(_onDeleteMenuItemRequested);
    on<LoadOnboardingStep>(_onLoadOnboardingStep);
    on<GetPaymentGatewaysRequested>(_onGetPaymentGatewaysRequested);
    on<SaveInventorySetupRequested>(_onSaveInventorySetupRequested);
    on<MarkOnboardingAsShown>(_onMarkOnboardingAsShown);
  }

  Future<void> _onLoadOnboardingStep(
    LoadOnboardingStep event,
    Emitter<OnboardingState> emit,
  ) async {
    final isShown = await isOnboardingShownUseCase.execute();
    if (isShown) {
      emit(OnboardingAlreadyShown());
    } else {
      final step = await getOnboardingStepUseCase.execute();
      emit(OnboardingStepLoaded(step));
    }
  }

  Future<void> _onMarkOnboardingAsShown(
    MarkOnboardingAsShown event,
    Emitter<OnboardingState> emit,
  ) async {
    await setOnboardingShownUseCase.execute();
  }

  Future<void> _onGetBusinessSetupRequested(
    GetBusinessSetupRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(BusinessSetupLoading());

    final result = await getBusinessSetupUseCase.execute(event.uniqueId);

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (setupData) => emit(BusinessSetupLoaded(setupData)),
    );
  }

  Future<void> _onSaveBusinessSetupRequested(
    SaveBusinessSetupRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(BusinessSetupSaving());

    final result = await saveBusinessSetupUseCase.execute(
      event.uniqueId,
      event.request,
    );

    await result.fold(
      (failure) async => emit(OnboardingError(failure.message)),
      (_) async {
        await saveOnboardingStepUseCase.execute(2);
        emit(BusinessSetupSaved());
      },
    );
  }

  Future<void> _onSaveBranchSetupRequested(
    SaveBranchSetupRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(BranchSetupSaving());

    final result = await saveBranchSetupUseCase.execute(
      event.uniqueId,
      event.request,
    );

    await result.fold(
      (failure) async => emit(OnboardingError(failure.message)),
      (_) async {
        await saveOnboardingStepUseCase.execute(3);
        emit(BranchSetupSaved());
      },
    );
  }

  Future<void> _onGetMenuSetupRequested(
    GetMenuSetupRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(MenuSetupLoading());

    final result = await getMenuSetupUseCase.execute(event.uniqueId);

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (menuData) => emit(MenuSetupLoaded(menuData)),
    );
  }

  Future<void> _onGetMenuItemsRequested(
    GetMenuItemsRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    List<MenuItemEntity> currentItems = [];
    if (event.isLoadMore && state is MenuItemsLoaded) {
      currentItems = (state as MenuItemsLoaded).items;
      emit(MenuItemsLoadingMore(currentItems, event.page));
    } else {
      emit(MenuItemsLoading());
    }

    final result = await getMenuItemsUseCase.execute(
      event.uniqueId,
      page: event.page,
    );

    result.fold((failure) => emit(OnboardingError(failure.message)), (
      paginatedData,
    ) {
      final newItems = event.isLoadMore
          ? [...currentItems, ...paginatedData.items]
          : paginatedData.items;

      emit(
        MenuItemsLoaded(
          items: newItems,
          currentPage: paginatedData.currentPage,
          hasMore: paginatedData.currentPage < paginatedData.lastPage,
        ),
      );
    });
  }

  Future<void> _onSaveMenuItemRequested(
    SaveMenuItemRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(MenuItemSaving());

    final result = await saveMenuItemUseCase.execute(
      event.uniqueId,
      event.request,
    );

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (_) => emit(MenuItemSaved()),
    );
  }

  Future<void> _onUpdateMenuItemRequested(
    UpdateMenuItemRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(MenuItemUpdating());

    final result = await updateMenuItemUseCase.execute(
      event.uniqueId,
      event.itemId,
      event.request,
    );

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (_) => emit(MenuItemUpdated()),
    );
  }

  Future<void> _onDeleteMenuItemRequested(
    DeleteMenuItemRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(MenuItemDeleting());

    final result = await deleteMenuItemUseCase.execute(
      event.uniqueId,
      event.itemId,
    );

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (_) => emit(MenuItemDeleted(event.itemId)),
    );
  }

  Future<void> _onGetPaymentGatewaysRequested(
    GetPaymentGatewaysRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(PaymentGatewaysLoading());

    final result = await getPaymentGatewaysUseCase.execute(event.uniqueId);

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (gateways) => emit(PaymentGatewaysLoaded(gateways)),
    );
  }

  Future<void> _onSaveInventorySetupRequested(
    SaveInventorySetupRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(InventorySetupSaving());

    final result = await saveInventorySetupUseCase.execute(
      event.uniqueId,
      event.request,
    );

    await result.fold(
      (failure) async => emit(OnboardingError(failure.message)),
      (_) async {
        await saveOnboardingStepUseCase.execute(6);
        emit(InventorySetupSaved());
      },
    );
  }
}
