import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_registers_usecase.dart';
import '../../domain/usecases/get_register_form_data_usecase.dart';
import '../../domain/usecases/create_register_usecase.dart';
import '../../domain/usecases/update_register_usecase.dart';
import '../../domain/usecases/delete_register_usecase.dart';
import '../../domain/usecases/get_sessions_usecase.dart';
import '../../domain/usecases/create_session_usecase.dart';
import '../../domain/usecases/close_session_usecase.dart';
import '../../domain/usecases/get_cash_movements_usecase.dart';
import '../../domain/usecases/get_session_details_usecase.dart';
import 'pos_event.dart';
import 'pos_state.dart';

class PosBloc extends Bloc<PosEvent, PosState> {
  final GetRegistersUseCase getRegistersUseCase;
  final GetRegisterFormDataUseCase getRegisterFormDataUseCase;
  final CreateRegisterUseCase createRegisterUseCase;
  final UpdateRegisterUseCase updateRegisterUseCase;
  final DeleteRegisterUseCase deleteRegisterUseCase;
  final GetSessionsUseCase getSessionsUseCase;
  final CreateSessionUseCase createSessionUseCase;
  final CloseSessionUseCase closeSessionUseCase;
  final GetCashMovementsUseCase getCashMovementsUseCase;
  final GetSessionDetailsUseCase getSessionDetailsUseCase;

  PosBloc({
    required this.getRegistersUseCase,
    required this.getRegisterFormDataUseCase,
    required this.createRegisterUseCase,
    required this.updateRegisterUseCase,
    required this.deleteRegisterUseCase,
    required this.getSessionsUseCase,
    required this.createSessionUseCase,
    required this.closeSessionUseCase,
    required this.getCashMovementsUseCase,
    required this.getSessionDetailsUseCase,
  }) : super(PosInitial()) {
    on<GetRegisters>((event, emit) async {
      emit(PosLoading());
      try {
        final registers = await getRegistersUseCase(event.uniqueId);
        emit(PosLoaded(registers));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<GetRegisterFormData>((event, emit) async {
      emit(PosActionLoading());
      try {
        final formData = await getRegisterFormDataUseCase(event.uniqueId);
        emit(RegisterFormDataLoaded(formData));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<GetSessionFormData>((event, emit) async {
      emit(PosActionLoading());
      try {
        final branchesData = await getRegisterFormDataUseCase(event.uniqueId);
        final registers = await getRegistersUseCase(event.uniqueId);
        emit(SessionFormDataLoaded(branchesData.branches, registers));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<CreateRegister>((event, emit) async {
      emit(PosActionLoading());
      try {
        await createRegisterUseCase(event.uniqueId, event.data);
        emit(RegisterCreated());
        add(GetRegisters(event.uniqueId));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<UpdateRegister>((event, emit) async {
      emit(PosActionLoading());
      try {
        await updateRegisterUseCase(
          event.uniqueId,
          event.registerId,
          event.data,
        );
        emit(RegisterUpdated());
        add(GetRegisters(event.uniqueId));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<DeleteRegister>((event, emit) async {
      emit(PosActionLoading());
      try {
        await deleteRegisterUseCase(event.uniqueId, event.registerId);
        emit(RegisterDeleted());
        add(GetRegisters(event.uniqueId));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<GetSessions>((event, emit) async {
      emit(PosLoading());
      try {
        final sessions = await getSessionsUseCase(event.uniqueId);
        emit(SessionsLoaded(sessions));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<CreateSession>((event, emit) async {
      emit(PosActionLoading());
      try {
        await createSessionUseCase(event.uniqueId, event.data);
        emit(SessionCreated());
        add(GetSessions(event.uniqueId));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<CloseSession>((event, emit) async {
      emit(PosActionLoading());
      try {
        await closeSessionUseCase(event.uniqueId, event.sessionId, event.data);
        emit(SessionClosed());
        add(GetSessions(event.uniqueId));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<GetCashMovements>((event, emit) async {
      emit(PosLoading());
      try {
        final cashMovements = await getCashMovementsUseCase(event.uniqueId);
        emit(CashMovementsLoaded(cashMovements));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });

    on<GetSessionDetails>((event, emit) async {
      emit(PosLoading());
      try {
        final sessionDetail = await getSessionDetailsUseCase(
          event.uniqueId,
          event.sessionId,
        );
        emit(SessionDetailsLoaded(sessionDetail));
      } catch (e) {
        emit(PosError(e.toString()));
      }
    });
  }
}
