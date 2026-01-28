import 'package:firebase_assignment/student_task.dart';
import 'package:flutter/material.dart';
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: StudentTask(),
      debugShowCheckedModeBanner: false,
    );
  }
}
