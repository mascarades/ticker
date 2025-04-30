import 'package:custom_library/domain/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'splash_state.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this._authRepository) : super(SplashState.loading());

  final AuthRepository _authRepository;

  void init() {
    emit(SplashState.success(_authRepository.isAuthed));
  }
}
