import 'dart:math';
import 'package:flutter/material.dart';

class Exercise4Page extends StatefulWidget {
  const Exercise4Page({Key? key}) : super(key: key);

  @override
  State<Exercise4Page> createState() => _Exercise4PageState();
}

class _Exercise4PageState extends State<Exercise4Page> {
  Color bg = Colors.white;
  String colorName = "Trắng";

  final Map<Color, String> predefinedColors = {
    Colors.red: "Đỏ",
    Colors.green: "Xanh lá",
    Colors.blue: "Xanh dương",
    Colors.yellow: "Vàng",
    Colors.purple: "Tím",
    Colors.orange: "Cam",
    Colors.pink: "Hồng",
    Colors.brown: "Nâu",
    Colors.grey: "Xám",
    Colors.black: "Đen",
    Colors.white: "Trắng",
  };

  void changeColor() {
    setState(() {
      final colors = predefinedColors.keys.toList();
      final index = Random().nextInt(colors.length);
      bg = colors[index];
      colorName = predefinedColors[bg]!;
    });
  }

  void resetColor() {
    setState(() {
      bg = Colors.white;
      colorName = "Trắng";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg, // nền thay đổi
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // HEADER GIỐNG FILE 2
              const Text(
                'Color Changer',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Ứng dụng đổi màu nền',
                style: TextStyle(fontSize: 18, color: Colors.grey[700]),
              ),

              const SizedBox(height: 40),

              // MÀU HIỆN TẠI
              const Text(
                "Màu hiện tại",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(colorName, style: const TextStyle(fontSize: 20)),

              const SizedBox(height: 40),

              // NÚT BẤM GIỐNG KIỂU LAYOUT FILE 2
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: changeColor,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("Đổi màu"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: resetColor,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      backgroundColor: Colors.grey,
                    ),
                    child: const Text("Đặt lại"),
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
