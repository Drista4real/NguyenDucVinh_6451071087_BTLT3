import 'package:flutter/material.dart';
import '../views/cau1_view.dart';

class Cau1App extends StatelessWidget {
  const Cau1App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Cau1View(),
    );
  }
}