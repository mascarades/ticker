part of 'welcome_bloc.dart';

abstract class WelcomeEvent {
  const WelcomeEvent();
}

class CreateAccountEvent extends WelcomeEvent {
  final String email;
  final String password;

  CreateAccountEvent({
    required this.email,
    required this.password,
  });
}

class SignInWithGoogle extends WelcomeEvent {
  const SignInWithGoogle();
}
