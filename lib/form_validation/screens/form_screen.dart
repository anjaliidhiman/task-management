import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/form_validation/bloc/form_valid_bloc.dart';
import 'package:interview/form_validation/bloc/form_valid_event.dart';
import 'package:interview/form_validation/bloc/form_valid_state.dart';
import 'package:interview/Task_management/screens/task_screen.dart';

class FormScreen extends StatelessWidget {
  const FormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formValidBloc = BlocProvider.of<FormValidationBloc>(context);

    final usernameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('Form Validation Using Bloc'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 20),
        child: BlocConsumer<FormValidationBloc, FormValidationStates>(
          bloc: formValidBloc,
          builder: (context, state) {
            if (state is FormLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                TextFormField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter Username',
                  ),
                ),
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
                ElevatedButton(
                  onPressed: () {
                    formValidBloc.add(
                      FormValidEvent(
                        username: usernameController.text,
                        email: emailController.text,
                        password: passwordController.text,
                      ),
                    );
                  },
                  child: Text('Form Validation'),
                ),
              ],
            );
          },
          listener: (context, state) async {
            if (state is FormInValidState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.err)));
            }
            if (state is FormValidState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Success')));

              await Future.delayed(Duration(seconds: 1));
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TaskScreen()),
              );
            }

            // if (state is FormInValidState) {
            //   ScaffoldMessenger.of(
            //     context,
            //   ).showSnackBar(SnackBar(content: Text(state.err)));
            // }

            // if (state is FormValidState) {
            //   ScaffoldMessenger.of(
            //     context,
            //   ).showSnackBar(SnackBar(content: Text('Success')));

            //   await Future.delayed(Duration(seconds: 1));

            //   Navigator.push(
            //     context,
            //     MaterialPageRoute(builder: (context) => HomeScreen()),
            //   );
            // }
          },
        ),
      ),
    );
  }
}
