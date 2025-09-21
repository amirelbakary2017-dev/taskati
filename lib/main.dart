import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'data/models/task_model.dart';
import 'presentation/pages/splash_page.dart';


void main() async {
WidgetsFlutterBinding.ensureInitialized();
await Hive.initFlutter();


Hive.registerAdapter(TaskModelAdapter() as TypeAdapter);
await Hive.openBox<TaskModel>('tasks');
await Hive.openBox('settings');


runApp(const TaskatiApp());
}

class TaskModelAdapter {
}


class TaskatiApp extends StatelessWidget {
const TaskatiApp({super.key});


@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Taskati',
theme: ThemeData(
primarySwatch: Colors.indigo,
scaffoldBackgroundColor: Colors.white,
),
home: const SplashPage(),
);
}
}