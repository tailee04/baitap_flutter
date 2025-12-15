import 'package:flutter/material.dart';
import '../exercises/exercise_9.dart';
import '../exercises/exercise_1.dart';
import '../exercises/exercise_2.dart';
import '../exercises/exercise_3.dart';
import '../exercises/exercise_4.dart';
import '../exercises/exercise_5.dart';
import '../exercises/exercise_6.dart';
import '../exercises/exercise_7.dart';
import '../exercises/exercise_8.dart';
import '../exercises/exercise_10.dart';
import '../exercises/exercise_11.dart';
import '../exercises/empty_exercise.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedExercise = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Thanh menu bên trái
          Container(
            width: 280,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(2, 0),
                ),
              ],
            ),
            child: Column(
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.school, color: Colors.white, size: 40),
                      SizedBox(height: 12),
                      Text(
                        'Bài tập Flutter',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Thực hành',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                // Menu items
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    children: [
                      _buildMenuItem(
                        icon: Icons.login,
                        title: 'Bài tập 1',
                        subtitle: 'Danh sách lớp học',
                        exerciseNumber: 1,
                      ),
                      _buildMenuItem(
                        icon: Icons.list_alt,
                        title: 'Bài tập 2',
                        subtitle: 'Danh sách địa điểm',
                        exerciseNumber: 2,
                      ),
                      _buildMenuItem(
                        icon: Icons.assignment,
                        title: 'Bài tập 3',
                        subtitle: 'Booking App',
                        exerciseNumber: 3,
                      ),
                      _buildMenuItem(
                        icon: Icons.quiz,
                        title: 'Bài tập 4',
                        subtitle: 'Đổi màu nền',
                        exerciseNumber: 4,
                      ),
                      _buildMenuItem(
                        icon: Icons.note,
                        title: 'Bài tập 5',
                        subtitle: 'Ứng dụng đếm số',
                        exerciseNumber: 5,
                      ),
                      _buildMenuItem(
                        icon: Icons.list,
                        title: 'Bài tập 6',
                        subtitle: 'Ứng dụng đếm ngược thời gian',
                        exerciseNumber: 6,
                      ),
                      _buildMenuItem(
                        icon: Icons.grid_view,
                        title: 'Bài tập 7',
                        subtitle: 'Form Login',
                        exerciseNumber: 7,
                      ),
                      _buildMenuItem(
                        icon: Icons.image,
                        title: 'Bài tập 8',
                        subtitle: 'Form Đăng Ký',
                        exerciseNumber: 8,
                      ),
                      _buildMenuItem(
                        icon: Icons.api,
                        title: 'Bài tập 9',
                        subtitle: 'Products API',
                        exerciseNumber: 9,
                      ),
                      _buildMenuItem(
                        icon: Icons.dashboard,
                        title: 'Bài tập 10',
                        subtitle: 'Web API',
                        exerciseNumber: 10,
                      ),
                      _buildMenuItem(
                        icon: Icons.api,
                        title: 'Bài tập 11',
                        subtitle: 'Login and Profile',
                        exerciseNumber: 11,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Nội dung bài tập bên phải
          Expanded(
            child: Container(
              color: Colors.grey[50],
              child: _buildExerciseContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required int exerciseNumber,
  }) {
    final isSelected = _selectedExercise == exerciseNumber;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2196F3).withOpacity(0.1) : null,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF2196F3) : Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: isSelected ? Colors.white : Colors.grey[600],
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? const Color(0xFF2196F3) : Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        onTap: () {
          setState(() {
            _selectedExercise = exerciseNumber;
          });
        },
      ),
    );
  }

  Widget _buildExerciseContent() {
    switch (_selectedExercise) {
      case 1:
        return const Exercise1Page();
      case 2:
        return const Exercise2Page();
      case 3:
        return const Exercise3Page();
      case 4:
        return const Exercise4Page();
      case 5:
        return const Exercise5Page();
      case 6:
        return const Exercise6Page();
      case 7:
        return const Exercise7Page();
      case 8:
        return const Exercise8Page();
      case 9:
        return const Exercise9Page();
      case 10:
        return const Exercise10Page();
      case 11:
        return const Exercise11Page();
      default:
        return EmptyExercise(exerciseNumber: _selectedExercise);
    }
  }
}
