abstract class FormValidationEvents {}

class FormValidEvent extends FormValidationEvents {
  final String username;
  final String email;
  final String password;

  FormValidEvent({
    required this.username,
    required this.email,
    required this.password,
  });
}

class FormInValidEvent extends FormValidationEvents {
  final String err;

  FormInValidEvent({required this.err});
}
