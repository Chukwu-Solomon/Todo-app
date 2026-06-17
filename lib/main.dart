import 'package:hive_flutter/hive_flutter.dart';
import 'package:solomon_todo/screens/intro_screen.dart';
import 'package:solomon_todo/screens/tasks_page.dart';
import 'package:flutter/material.dart';


void main() async{
  await Hive.initFlutter("hive_box");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: 'intro',
      routes: {
        'intro': (context) => IntroPage(),
        'tasks':(context) => TasksPage(),
      },
    );
  }
}