import 'package:flutter/material.dart';
import 'package:todo_app/screens/task_screen.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.lightBlueAccent,
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            color: Colors.white,
            fontSize: 50.0,
            fontWeight: FontWeight.w700,
          ),
          headlineSmall: TextStyle(color: Colors.white, fontSize: 18.0),
          bodySmall: TextStyle(color: Colors.black54, fontSize: 16.0),
        ),
      ),
      home: TaskScreen(),
    ),
  );
}
