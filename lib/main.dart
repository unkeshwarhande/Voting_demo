import 'package:flutter/material.dart';
import 'package:voting_demo/voting_demo_screen.dart';
void main() {
  runApp(const VotingApp());
}

class VotingApp extends StatelessWidget {
  const VotingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const VotingScreen(),
    );
  }
}


