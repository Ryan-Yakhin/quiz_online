import 'package:flutter/material.dart';

void main() {
  runApp(const Loading());
}

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person, size: 150,),
              const SizedBox(height: 20,),
              Icon(Icons.person, size: 150,)
            ],
          ),
        ),
      ),
    );
  }
}
