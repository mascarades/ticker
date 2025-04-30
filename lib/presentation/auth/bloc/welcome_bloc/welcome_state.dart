part of 'welcome_bloc.dart';

sealed class WelcomeState {
  const WelcomeState();
}

class WelcomeInitial extends WelcomeState {
  const WelcomeInitial();
}

class WelcomeLoading extends WelcomeState {
  const WelcomeLoading();
}

class WelcomeSuccess extends WelcomeState {
  const WelcomeSuccess();
}

class WelcomeFailure extends WelcomeState {
  const WelcomeFailure({required this.message});

  final String message;
}
