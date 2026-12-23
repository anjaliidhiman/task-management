abstract class LoginEvents {}

class LoggedInEvent extends LoginEvents {
  final String email;
  final String password;
  LoggedInEvent({required this.email, required this.password});
}

class LoggedOutEvent extends LoginEvents {}
