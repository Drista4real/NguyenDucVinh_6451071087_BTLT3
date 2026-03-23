import 'package:flutter/material.dart';

class Cau5View extends StatefulWidget {
  const Cau5View({super.key});

  @override
  State<Cau5View> createState() => _Cau5ViewState();
}

class _Cau5ViewState extends State<Cau5View> {
  double x = 0;
  double y = 0;

  void _updatePosition(PointerEvent event) {
    setState(() {
      x = event.position.dx;
      y = event.position.dy;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 5 - Pointer Events"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Nguyễn Đức Vinh - 6451071087",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Text(
            "X: ${x.toStringAsFixed(2)} | Y: ${y.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 18),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Listener(
              onPointerDown: _updatePosition,
              onPointerMove: _updatePosition,
              child: Container(
                width: double.infinity,
                color: Colors.blue[100],
                child: const Center(
                  child: Text(
                    "Chạm vào đây",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}