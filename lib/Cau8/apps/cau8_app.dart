import 'package:flutter/material.dart';
import '../views/cau8_view.dart';

class Cau8App extends StatelessWidget {
  const Cau8App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Cau8View(),
    );
  }
}