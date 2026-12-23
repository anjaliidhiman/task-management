import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/Task_management/bloc/login_bloc/login_events.dart';
import 'package:interview/Task_management/bloc/login_bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvents, LoginState> {
  LoginBloc() : super(InitialLoginState()) {
    on<LoggedInEvent>((event, emit) async {
      emit(LoadingLoginState());

      await Future.delayed(Duration(seconds: 1));

      if (event.email == 'anjali@gmail.com' && event.password == 'anjali@14') {
        emit(SuceessLoginState(msg: 'Sucessfully LoggIn'));
      } else {
        emit(FailerLoginState(err: 'InValid!!'));
      }
    });
  }
}
