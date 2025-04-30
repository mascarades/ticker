import 'package:custom_library/domain/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'welcome_event.dart';
part 'welcome_state.dart';

@injectable
class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  WelcomeBloc({
    required AuthRepository authRepository,
  })  : _authRepository = authRepository,
        super(const WelcomeInitial()) {
    on<CreateAccountEvent>(_onCreateAccount);
    on<SignInWithGoogle>(_onSignInWithGoogle);
  }

  final AuthRepository _authRepository;

  Future<void> _onCreateAccount(CreateAccountEvent event, Emitter<WelcomeState> emit) async {
    emit(const WelcomeLoading());
    final result = await _authRepository.signUpWithPassword(event.email, event.password);
    result.fold(
      (failure) => emit(WelcomeFailure(message: failure.toString())),
      (user) => emit(const WelcomeSuccess()),
    );
  }

  Future<void> _onSignInWithGoogle(SignInWithGoogle event, Emitter<WelcomeState> emit) async {
    emit(const WelcomeLoading());
    final result = await _authRepository.signInWithGoogle();
    result.fold(
      (failure) => emit(WelcomeFailure(message: failure.toString())),
      (user) => emit(const WelcomeSuccess()),
    );
  }
}
