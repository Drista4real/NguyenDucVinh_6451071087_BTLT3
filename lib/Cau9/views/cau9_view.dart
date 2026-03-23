import 'package:flutter/material.dart';

class Cau9View extends StatefulWidget {
  const Cau9View({super.key});

  @override
  State<Cau9View> createState() => _Cau9ViewState();
}

class _Cau9ViewState extends State<Cau9View> {
  final PageController _controller = PageController();

  // 1. Thay đổi danh sách đường dẫn ảnh local
  final List<String> images = [
    "assets/img1.jpg",
    "assets/img2.jpg",
    "assets/img3.jpg",
  ];

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 9 - Swipe Image"),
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
            "Image ${currentPage + 1}/3",
            style: const TextStyle(fontSize: 18),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: images.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset( // 2. Đổi từ Image.network sang Image.asset
                      images[index],
                      fit: BoxFit.cover,
                      // Thêm xử lý lỗi nếu không tìm thấy ảnh
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Text("Không tìm thấy ảnh trong assets"),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
