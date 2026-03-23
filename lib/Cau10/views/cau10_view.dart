import 'package:flutter/material.dart';

class Cau10View extends StatefulWidget {
  const Cau10View({super.key});

  @override
  State<Cau10View> createState() => _Cau10ViewState();
}

class _Cau10ViewState extends State<Cau10View> {
  List<String> items = [
    "Item 1",
    "Item 2",
    "Item 3",
    "Item 4",
  ];

  void _removeItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Câu 10 - Swipe to Delete"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          const Text(
            "Nguyễn Đức Vinh - 6451071087",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: Key(items[index]),
                  direction: DismissDirection.endToStart, // swipe trái
                  onDismissed: (direction) {
                    _removeItem(index);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${items.isNotEmpty ? "Deleted" : "List empty"}"),
                      ),
                    );
                  },
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red,
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                  ),
                  child: ListTile(
                    title: Text(items[index]),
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