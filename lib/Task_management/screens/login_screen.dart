import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/Task_management/bloc/login_bloc/login_bloc.dart';
import 'package:interview/Task_management/bloc/login_bloc/login_events.dart';
import 'package:interview/Task_management/bloc/login_bloc/login_state.dart';
import 'package:interview/Task_management/screens/task_screen.dart';

class BlocLoginScreen extends StatelessWidget {
  BlocLoginScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loginBloc = BlocProvider.of<LoginBloc>(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: BlocConsumer<LoginBloc, LoginState>(
          bloc: loginBloc,
          builder: (context, state) {
            if (state is LoadingLoginState) {
              return Center(child: CircularProgressIndicator());
            }

            return Column(
              children: [
                const SizedBox(height: 30),
                Icon(Icons.lock_open, size: 60, color: Colors.grey),
                const SizedBox(height: 15),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter Email',
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter Password',
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 10,
                      ),
                    ),
                    onPressed: () {
                      loginBloc.add(
                        LoggedInEvent(
                          email: emailController.text,
                          password: passwordController.text,
                        ),
                      );

                      emailController.clear();
                      passwordController.clear();
                    },
                    child: Text('Login', style: TextStyle(fontSize: 17)),
                  ),
                ),
              ],
            );
          },
          listener: (context, state) async {
            if (state is FailerLoginState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.err)));
            }
            if (state is SuceessLoginState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.msg)));
              await Future.delayed(Duration(seconds: 1));
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => TaskScreen()),
              );
            }
          },
        ),
      ),
    );
  }
}
