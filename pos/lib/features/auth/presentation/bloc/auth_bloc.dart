import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos/features/auth/domain/usecases/check_auth_status_usecase.dart';
import 'package:pos/features/auth/domain/usecases/find_organization_usecase.dart';
import 'package:pos/features/auth/domain/usecases/login_usecase.dart';
import 'package:pos/features/auth/domain/usecases/logout_usecase.dart';
import 'package:pos/features/auth/presentation/bloc/auth_event.dart';
import 'package:pos/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FindOrganizationUseCase findOrganizationUseCase;
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final CheckAuthStatusUseCase checkAuthStatusUseCase;

  AuthBloc({
    required this.findOrganizationUseCase,
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.checkAuthStatusUseCase,
  }) : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<FindOrganizationRequested>(_onFindOrganizationRequested);
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    final status = await checkAuthStatusUseCase.execute();
    if (status.isAuthenticated) {
      emit(Authenticated(uniqueId: status.uniqueId!, token: status.token!));
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _onFindOrganizationRequested(
    FindOrganizationRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await findOrganizationUseCase.execute(event.uniqueId);

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (organization) => emit(FindOrganizationSuccess(organization)),
    );
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await loginUseCase.execute(
      uniqueId: event.uniqueId,
      email: event.email,
      password: event.password,
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(LoginSuccess(user, event.uniqueId)),
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final currentState = state;
    if (currentState is Authenticated) {
      await logoutUseCase.execute(currentState.uniqueId);
    } else {
      // Fallback if state is not authenticated but logout is called
      final uniqueId = await findOrganizationUseCase.repository.getUniqueId();
      if (uniqueId != null) {
        await logoutUseCase.execute(uniqueId);
      } else {
        await findOrganizationUseCase.repository.clearSession();
      }
    }
    emit(Unauthenticated());
  }
}
