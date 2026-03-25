import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/menus/domain/repositories/menus_repository.dart';
import 'menus_event.dart';
import 'menus_state.dart';

class MenusBloc extends Bloc<MenusEvent, MenusState> {
  final MenusRepository repository;

  MenusBloc({required this.repository}) : super(MenusInitial()) {
    on<FetchMenus>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());

      final result = await repository.getMenus(event.uniqueId);

      result.fold((failure) => emit(MenusError(failure.message)), (menus) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(menus: menus));
        } else {
          emit(
            currentLoadedState?.copyWith(menus: menus) ??
                MenusLoaded(menus: menus),
          );
        }
      });
    });

    on<FetchMenuItems>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());

      final result = await repository.getMenuItems(event.uniqueId);

      result.fold((failure) => emit(MenusError(failure.message)), (items) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(items: items));
        } else {
          emit(
            currentLoadedState?.copyWith(items: items) ??
                MenusLoaded(items: items),
          );
        }
      });
    });

    on<FetchCategories>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());

      final result = await repository.getCategories(event.uniqueId);

      result.fold((failure) => emit(MenusError(failure.message)), (categories) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(categories: categories));
        } else {
          emit(
            currentLoadedState?.copyWith(categories: categories) ??
                MenusLoaded(categories: categories),
          );
        }
      });
    });

    on<FetchOptions>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());

      final result = await repository.getOptions(event.uniqueId);

      result.fold((failure) => emit(MenusError(failure.message)), (options) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(options: options));
        } else {
          emit(
            currentLoadedState?.copyWith(options: options) ??
                MenusLoaded(options: options),
          );
        }
      });
    });

    on<DeleteMenu>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.deleteMenu(event.uniqueId, event.menuId);
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Menu deleted successfully')),
      );
    });

    on<DeleteMenuItem>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.deleteMenuItem(
        event.uniqueId,
        event.itemId,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Item deleted successfully')),
      );
    });

    on<DeleteCategory>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.deleteCategory(
        event.uniqueId,
        event.categoryId,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Category deleted successfully')),
      );
    });

    on<DeleteOption>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.deleteOption(
        event.uniqueId,
        event.optionId,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Option deleted successfully')),
      );
    });

    on<FetchMenuFormData>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());
      final result = await repository.getMenuFormData(event.uniqueId);
      result.fold((failure) => emit(MenusError(failure.message)), (formData) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(formData: formData));
        } else {
          emit(
            currentLoadedState?.copyWith(formData: formData) ??
                MenusLoaded(formData: formData),
          );
        }
      });
    });

    on<CreateMenuEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.createMenu(event.uniqueId, event.params);
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Menu created successfully')),
      );
    });

    on<UpdateMenuEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.updateMenu(event.uniqueId, event.params);
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Menu updated successfully')),
      );
    });

    on<FetchMenuItemFormData>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());
      final result = await repository.getMenuItemFormData(event.uniqueId);
      result.fold((failure) => emit(MenusError(failure.message)), (formData) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(menuItemFormData: formData));
        } else {
          emit(
            currentLoadedState?.copyWith(menuItemFormData: formData) ??
                MenusLoaded(menuItemFormData: formData),
          );
        }
      });
    });

    on<CreateMenuItemEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.createMenuItem(
        event.uniqueId,
        event.params,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Item created successfully')),
      );
    });

    on<UpdateMenuItemEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.updateMenuItem(
        event.uniqueId,
        event.params,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Item updated successfully')),
      );
    });

    on<SearchBranches>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      final result = await repository.searchActiveBranches(
        event.uniqueId,
        event.query,
      );
      result.fold((failure) => emit(MenusError(failure.message)), (branches) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(searchedBranches: branches));
        } else {
          emit(
            currentLoadedState?.copyWith(searchedBranches: branches) ??
                MenusLoaded(searchedBranches: branches),
          );
        }
      });
    });

    on<SearchItems>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      final result = await repository.searchActiveItems(
        event.uniqueId,
        event.query,
      );
      result.fold((failure) => emit(MenusError(failure.message)), (items) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(searchedItems: items));
        } else {
          emit(
            currentLoadedState?.copyWith(searchedItems: items) ??
                MenusLoaded(searchedItems: items),
          );
        }
      });
    });

    on<FetchCategoryFormData>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());
      final result = await repository.getCategoryFormData(event.uniqueId);
      result.fold((failure) => emit(MenusError(failure.message)), (formData) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(categoryFormData: formData));
        } else {
          emit(
            currentLoadedState?.copyWith(categoryFormData: formData) ??
                MenusLoaded(categoryFormData: formData),
          );
        }
      });
    });

    on<CreateCategoryEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.createCategory(
        event.uniqueId,
        event.params,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Category created successfully')),
      );
    });

    on<UpdateCategoryEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.updateCategory(
        uniqueId: event.uniqueId,
        categoryId: event.categoryId,
        params: event.params,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Category updated successfully')),
      );
    });

    on<FetchOptionFormData>((event, emit) async {
      final currentLoadedState = state is MenusLoaded
          ? state as MenusLoaded
          : null;
      emit(MenusLoading());
      final result = await repository.getMenuFormData(
        event.uniqueId,
      ); // Reusing getMenuFormData for options as structure is same
      result.fold((failure) => emit(MenusError(failure.message)), (formData) {
        final s = state;
        if (s is MenusLoaded) {
          emit(s.copyWith(optionFormData: formData));
        } else {
          emit(
            currentLoadedState?.copyWith(optionFormData: formData) ??
                MenusLoaded(optionFormData: formData),
          );
        }
      });
    });

    on<CreateOptionEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.createOption(
        uniqueId: event.uniqueId,
        params: event.params,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Option created successfully')),
      );
    });

    on<UpdateOptionEvent>((event, emit) async {
      emit(MenusLoading());
      final result = await repository.updateOption(
        uniqueId: event.uniqueId,
        optionId: event.optionId,
        params: event.params,
      );
      result.fold(
        (failure) => emit(MenusError(failure.message)),
        (_) => emit(const MenusActionSuccess('Option updated successfully')),
      );
    });
  }
}
