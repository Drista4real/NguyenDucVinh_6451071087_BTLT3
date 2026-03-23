import 'package:flutter/material.dart';
import '../views/cau9_view.dart';

class Cau9App extends StatelessWidget {
  const Cau9App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Cau9View(),
    );
  }
}