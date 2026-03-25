import 'package:equatable/equatable.dart';
import 'package:pos/features/onboarding/domain/entities/business_setup_entity.dart';
import 'package:pos/features/onboarding/domain/entities/menu_setup_entity.dart';
import 'package:pos/features/onboarding/domain/entities/payment_gateway_entity.dart';

abstract class OnboardingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OnboardingInitial extends OnboardingState {}

class BusinessSetupLoading extends OnboardingState {}

class BusinessSetupLoaded extends OnboardingState {
  final BusinessSetupEntity setupData;

  BusinessSetupLoaded(this.setupData);

  @override
  List<Object?> get props => [setupData];
}

class BusinessSetupSaving extends OnboardingState {}

class BusinessSetupSaved extends OnboardingState {}

class BranchSetupSaving extends OnboardingState {}

class BranchSetupSaved extends OnboardingState {}

class MenuSetupLoading extends OnboardingState {}

class MenuSetupLoaded extends OnboardingState {
  final MenuSetupEntity menuData;

  MenuSetupLoaded(this.menuData);

  @override
  List<Object?> get props => [menuData];
}

class MenuItemsLoading extends OnboardingState {}

class MenuItemsLoadingMore extends OnboardingState {
  final List<MenuItemEntity> existingItems;
  final int currentPage;

  MenuItemsLoadingMore(this.existingItems, this.currentPage);

  @override
  List<Object?> get props => [existingItems, currentPage];
}

class MenuItemsLoaded extends OnboardingState {
  final List<MenuItemEntity> items;
  final int currentPage;
  final bool hasMore;

  MenuItemsLoaded({
    required this.items,
    this.currentPage = 1,
    this.hasMore = false,
  });

  @override
  List<Object?> get props => [items, currentPage, hasMore];
}

class MenuItemSaving extends OnboardingState {}

class MenuItemSaved extends OnboardingState {}

class MenuItemUpdating extends OnboardingState {}

class MenuItemUpdated extends OnboardingState {}

class MenuItemDeleting extends OnboardingState {}

class MenuItemDeleted extends OnboardingState {
  final int itemId;

  MenuItemDeleted(this.itemId);

  @override
  List<Object?> get props => [itemId];
}

class OnboardingError extends OnboardingState {
  final String message;

  OnboardingError(this.message);

  @override
  List<Object?> get props => [message];
}

class OnboardingStepLoaded extends OnboardingState {
  final int step;

  OnboardingStepLoaded(this.step);

  @override
  List<Object?> get props => [step];
}

class PaymentGatewaysLoading extends OnboardingState {}

class PaymentGatewaysLoaded extends OnboardingState {
  final List<PaymentGatewayEntity> gateways;

  PaymentGatewaysLoaded(this.gateways);

  @override
  List<Object?> get props => [gateways];
}

class InventorySetupSaving extends OnboardingState {}

class InventorySetupSaved extends OnboardingState {}

class OnboardingAlreadyShown extends OnboardingState {}
