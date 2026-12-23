import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/form_validation/bloc/form_valid_bloc.dart';

import 'package:interview/Task_management/bloc/login_bloc/login_bloc.dart';
import 'package:interview/Task_management/bloc/task_bloc/task_bloc.dart';
import 'package:interview/Task_management/screens/login_screen.dart';
import 'package:interview/Task_management/screens/task_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginBloc()),
        BlocProvider(create: (context) => FormValidationBloc()),
        BlocProvider(create: (context) => TaskBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // home: BlocLoginScreen(),
        home: TaskScreen(),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:interview/task_management/login_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Hive.initFlutter();
//   await Hive.openBox('UserBox');
//   await Hive.openBox('TaskBox');
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: ThemeData(useMaterial3: false),
//       debugShowCheckedModeBanner: false,
//       home: LoginScreen(),
//     );
//   }
// }
