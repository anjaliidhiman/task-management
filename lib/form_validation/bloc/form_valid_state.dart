abstract class FormValidationStates {}

class InitialFormValidState extends FormValidationStates {}

class FormLoadingState extends FormValidationStates {}

class FormValidState extends FormValidationStates {}

class FormInValidState extends FormValidationStates {
  final String err;
  FormInValidState({required this.err});
}
