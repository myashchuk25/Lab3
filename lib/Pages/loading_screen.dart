import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFF2b2a26),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              Image.asset(
                'assets/images/logo.jpg',
                width: 700,
                height: 700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

