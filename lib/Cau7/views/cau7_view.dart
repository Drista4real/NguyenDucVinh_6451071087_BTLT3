import 'package:flutter/material.dart';

class Cau7View extends StatefulWidget {
  const Cau7View({super.key});

  @override
  State<Cau7View> createState() => _Cau7ViewState();
}

class _Cau7ViewState extends State<Cau7View> {
  double position = 0; // vị trí nút (0 → 300)
  double maxWidth = 300;

  double get value => (position / maxWidth) * 100;

  void _updatePosition(DragUpdateDetails details) {
    setState(() {
      position += details.delta.dx;

      // Giới hạn
      if (position < 0) position = 0;
      if (position > maxWidth) position = maxWidth;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 7 - Custom Slider"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Nguyễn Đức Vinh - 6451071087",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          Text(
            "Value: ${value.toStringAsFixed(0)}",
            style: const TextStyle(fontSize: 22),
          ),

          const SizedBox(height: 40),

          Center(
            child: SizedBox(
              width: maxWidth,
              height: 50,
              child: Stack(
                children: [
                  // Thanh nền
                  Container(
                    height: 5,
                    margin: const EdgeInsets.only(top: 22),
                    color: Colors.grey,
                  ),

                  // Nút tròn kéo
                  Positioned(
                    left: position,
                    top: 10,
                    child: GestureDetector(
                      onPanUpdate: _updatePosition,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}