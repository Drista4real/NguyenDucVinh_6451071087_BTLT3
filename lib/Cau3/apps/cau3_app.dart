import 'package:flutter/material.dart';
import '../views/cau3_view.dart';

class Cau3App extends StatelessWidget {
  const Cau3App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Cau3View(),
    );
  }
}