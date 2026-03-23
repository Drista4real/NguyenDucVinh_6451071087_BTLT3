import 'package:flutter/material.dart';

class Cau4View extends StatefulWidget {
  const Cau4View({super.key});

  @override
  State<Cau4View> createState() => _Cau4ViewState();
}

class _Cau4ViewState extends State<Cau4View> {
  int tapCount = 0;

  void _increaseCount() {
    setState(() {
      tapCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 4 - Tap Counter"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Nguyễn Đức Vinh - 6451071087",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            Text(
              "Tap count: $tapCount",
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _increaseCount,
              child: const Text("Tap Here"),
            ),
          ],
        ),
      ),
    );
  }
}
