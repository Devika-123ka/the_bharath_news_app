import 'package:flutter/material.dart';

class Creator_screen extends StatefulWidget {
  const Creator_screen({super.key});

  @override
  State<Creator_screen> createState() => _Creator_screenState();
}

class _Creator_screenState extends State<Creator_screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Create screen"),),
    );
  }
}