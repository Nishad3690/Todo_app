import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app/pages/home_page.dart';

void main() async{

  //initialize the hive
  await Hive.initFlutter();

  //open a box
  var box = await Hive.openBox('mybox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color.fromARGB(255, 244, 239, 195),
    primary: const Color.fromARGB(255, 232, 197, 80),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: const Color.fromARGB(255, 232, 187, 74),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: const Color.fromARGB(255, 232, 187, 74),
  ),
),
    );
  }
}