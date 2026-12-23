import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/form_validation/bloc/form_valid_event.dart';
import 'package:interview/form_validation/bloc/form_valid_state.dart';

class FormValidationBloc
    extends Bloc<FormValidationEvents, FormValidationStates> {
  FormValidationBloc() : super(InitialFormValidState()) {
    on<FormValidEvent>((event, emit) async {
      emit(FormLoadingState());
      await Future.delayed(Duration(seconds: 1));
      if (event.email.isEmpty ||
          event.password.isEmpty ||
          event.username.isEmpty) {
        emit(FormInValidState(err: 'Please Fill all fields'));
      } else if (!event.email.contains('@') || !event.email.contains('.')) {
        emit(FormInValidState(err: 'Please Fill Valid Email'));
      } else if (event.password.length < 6) {
        emit(FormInValidState(err: 'Password length should be 6 chara'));
      } else {
        emit(FormValidState());
      }
    });
  }
}
