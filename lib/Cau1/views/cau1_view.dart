import 'package:flutter/material.dart';

class Cau1View extends StatelessWidget {
  const Cau1View({super.key});

  void _showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('You tapped the box!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 1 - Tap Demo"),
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
              onTap: () => _showSnackBar(context),
              child: Container(
                width: 150,
                height: 150,
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}