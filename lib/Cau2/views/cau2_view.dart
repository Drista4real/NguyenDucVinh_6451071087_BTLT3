import 'package:flutter/material.dart';

class Cau2View extends StatefulWidget {
  const Cau2View({super.key});

  @override
  State<Cau2View> createState() => _Cau2ViewState();
}

class _Cau2ViewState extends State<Cau2View> {
  Color boxColor = Colors.blue;

  void _changeColor() {
    setState(() {
      boxColor = boxColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 2 - Double Tap"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Nguyễn Đức Vinh - 6451071087",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          Center(
            child: GestureDetector(
              onDoubleTap: _changeColor,
              child: Container(
                width: 150,
                height: 150,
                color: boxColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}