import 'dart:async';
import 'package:flutter/material.dart';

class Exercise6Page extends StatefulWidget {
  const Exercise6Page({super.key});

  @override
  State<Exercise6Page> createState() => _Exercise6PageState();
}

class _Exercise6PageState extends State<Exercise6Page> {
  TextEditingController _controller = TextEditingController();
  int _remainingSeconds = 0;
  Timer? _timer;

  void startTimer() {
    if (_controller.text.isEmpty) return;
    int inputSeconds = int.tryParse(_controller.text) ?? 0;
    if (inputSeconds <= 0) return;

    setState(() {
      _remainingSeconds = inputSeconds;
    });

    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _timer?.cancel();
          _showTimeUpDialog();
        }
      });
    });
  }

  void resetTimer() {
    _timer?.cancel();
    setState(() {
      _remainingSeconds = 0;
      _controller.clear();
    });
  }

  void _showTimeUpDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Row(
          children: const [
            Icon(Icons.timer, color: Colors.red),
            SizedBox(width: 10),
            Text("Hết thời gian!"),
          ],
        ),
        content: const Text("Thời gian đã kết thúc."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  String formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    String mStr = minutes.toString().padLeft(2, '0');
    String sStr = seconds.toString().padLeft(2, '0');
    return "$mStr:$sStr";
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color darkPurple = const Color(0xFF800080);
    Color lightGray = const Color(0xFFD3D3D3);
    Color darkGray = const Color(0xFF555555);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(crossAxisAlignment: CrossAxisAlignment.start),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.timer_outlined),
                        onPressed: () {},
                        iconSize: 28,
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.settings_outlined),
                        onPressed: () {},
                        iconSize: 28,
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Nội dung chính
              Center(
                child: Column(
                  children: [
                    const Text(
                      "Nhập số giây cần đếm",
                      style: TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 200,
                      child: TextField(
                        controller: _controller,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Hiển thị thời gian
                    Text(
                      formatTime(_remainingSeconds),
                      style: const TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Nút điều khiển
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: startTimer,
                          icon: const Icon(Icons.play_arrow),
                          label: const Text("Bắt đầu"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: lightGray,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 15,
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        ElevatedButton.icon(
                          onPressed: resetTimer,
                          icon: const Icon(Icons.refresh),
                          label: const Text(
                            "Đặt lại",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkGray,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
