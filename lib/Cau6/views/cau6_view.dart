import 'package:flutter/material.dart';

class Cau6View extends StatefulWidget {
  const Cau6View({super.key});

  @override
  State<Cau6View> createState() => _Cau6ViewState();
}

class _Cau6ViewState extends State<Cau6View> {
  double top = 200;
  double left = 150;

  void _onDragUpdate(DragUpdateDetails details) {
    setState(() {
      left += details.delta.dx;
      top += details.delta.dy;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 6 - Drag Circle"),
      ),
      body: Stack(
        children: [
          // Thông tin sinh viên
          Positioned(
            top: 20,
            left: 20,
            child: const Text(
              "Nguyễn Đức Vinh - 6451071087",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // Hình tròn có thể kéo
          Positioned(
            top: top,
            left: left,
            child: GestureDetector(
              onPanUpdate: _onDragUpdate,
              child: Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}