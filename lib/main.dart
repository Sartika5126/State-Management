import 'package:flutter/material.dart';
import 'package:praktikum_state_management/pages/task_screen.dart';
import 'package:praktikum_state_management/provider/task_data.dart';
import 'package:provider/provider.dart';
// import 'task_data.dart';
// import 'task_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => TaskData(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Provider Demo',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const TaskScreen(),
    );
  }
}

