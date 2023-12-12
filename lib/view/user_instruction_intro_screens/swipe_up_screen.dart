import 'package:flutter/material.dart';
import '../../core/api_mixin.dart';

class SwipeUpScreen extends StatelessWidget with BaseContextHelpers{
  const SwipeUpScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
           colors: [
              Colors.white.withOpacity(1), // Adjust opacity or change the color stops
              Colors.grey.withOpacity(0.8), // Intermediate color for smoother transition
              Colors.black.withOpacity(1), // Adjust opacity or change the color stops
            ],
          
          ),
        ),
       )
    );
  }
}