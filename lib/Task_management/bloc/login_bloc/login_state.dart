abstract class LoginState {}

class InitialLoginState extends LoginState {}

class LoadingLoginState extends LoginState {}

class SuceessLoginState extends LoginState {
  final String msg;
  SuceessLoginState({required this.msg});
}

class FailerLoginState extends LoginState {
  final String err;
  FailerLoginState({required this.err});
}

class LogOutState extends LoginState {}
