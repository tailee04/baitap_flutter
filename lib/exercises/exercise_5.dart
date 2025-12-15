import 'dart:math';
import 'package:flutter/material.dart';

class Exercise5Page extends StatefulWidget {
  const Exercise5Page({Key? key}) : super(key: key);

  @override
  State<Exercise5Page> createState() => _Exercise5PageState();
}

class _Exercise5PageState extends State<Exercise5Page> {
  int counter = 0;
  Color numberColor = Colors.black;

  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.orange,
    Colors.pink,
    Colors.brown,
    Colors.teal,
    Colors.indigo,
  ];

  void increase() {
    setState(() {
      counter++;
      numberColor = colors[Random().nextInt(colors.length)];
    });
  }

  void decrease() {
    setState(() {
      counter--;
      numberColor = colors[Random().nextInt(colors.length)];
    });
  }

  void reset() {
    setState(() {
      counter = 0;
      numberColor = colors[Random().nextInt(colors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // HEADER GIỐNG STYLE EXERCISE2PAGE
              const Text(
                "Counter App",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Ứng dụng đếm số",
                style: TextStyle(fontSize: 18, color: Colors.grey[700]),
              ),

              const SizedBox(height: 40),

              // TIÊU ĐỀ
              const Text(
                "Giá trị hiện tại",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),

              // HIỂN THỊ SỐ
              Text(
                "$counter",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: numberColor,
                ),
              ),

              const SizedBox(height: 40),

              // CÁC NÚT BẤM — ĐỂ GIỮ STYLE GIỐNG EX2 PAGE
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: decrease,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                    ),
                    child: const Text("- Giảm"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: reset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                    ),
                    child: const Text("Đặt lại"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: increase,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                    ),
                    child: const Text("+ Tăng"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
