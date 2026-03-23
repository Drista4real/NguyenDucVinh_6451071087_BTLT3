import 'package:flutter/material.dart';

class Cau8View extends StatefulWidget {
  const Cau8View({super.key});

  @override
  State<Cau8View> createState() => _Cau8ViewState();
}

class _Cau8ViewState extends State<Cau8View> {
  // 9 ô → lưu trạng thái màu
  List<bool> isTapped = List.generate(9, (_) => false);

  void _toggleColor(int index) {
    setState(() {
      isTapped[index] = !isTapped[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 8 - Grid Gesture"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Nguyễn Đức Vinh - 6451071087",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: GridView.builder(
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => _toggleColor(index),
                    child: Container(
                      color: isTapped[index]
                          ? Colors.blue
                          : Colors.grey[300],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}