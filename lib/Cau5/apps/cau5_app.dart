import 'package:flutter/material.dart';
import '../views/cau5_view.dart';

class Cau5App extends StatelessWidget {
  const Cau5App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Cau5View(),
    );
  }
}