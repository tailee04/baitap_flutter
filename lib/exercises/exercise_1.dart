import 'package:flutter/material.dart';

class Exercise1Page extends StatelessWidget {
  const Exercise1Page({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCourseCard(
            title: 'XML và ứng dụng - Nhóm 1',
            code: '2025-2026.1.TIN4583.001',
            students: 58,
            gradient: const LinearGradient(
              colors: [Color(0xFF37474F), Color(0xFF546E7A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            illustrationColor: Colors.orange,
          ),
          const SizedBox(height: 16),
          _buildCourseCard(
            title: 'Lập trình ứng dụng cho các thiết bị di động',
            code: '2025-2026.1.TIN4403.006',
            students: 55,
            gradient: const LinearGradient(
              colors: [Color(0xFF424242), Color(0xFF616161)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            illustrationColor: Colors.deepOrange,
          ),
          const SizedBox(height: 16),
          _buildCourseCard(
            title: 'Lập trình ứng dụng cho các thiết bị di động',
            code: '2025-2026.1.TIN4403.005',
            students: 52,
            gradient: const LinearGradient(
              colors: [Color(0xFF424242), Color(0xFF616161)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            illustrationColor: Colors.deepOrange,
          ),
          const SizedBox(height: 16),
          _buildCourseCard(
            title: 'Lập trình ứng dụng cho các thiết bị di động',
            code: '2025-2026.1.TIN4403.004',
            students: 50,
            gradient: const LinearGradient(
              colors: [Color(0xFF1565C0), Color(0xFF1976D2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            illustrationColor: Colors.amber,
          ),
          const SizedBox(height: 16),
          _buildCourseCard(
            title: 'Lập trình ứng dụng cho các thiết bị di động',
            code: '2025-2026.1.TIN4403.003',
            students: 52,
            gradient: const LinearGradient(
              colors: [Color(0xFF37474F), Color(0xFF546E7A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            illustrationColor: Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required String title,
    required String code,
    required int students,
    required Gradient gradient,
    required Color illustrationColor,
  }) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Illustrations
          Positioned(
            right: 20,
            top: 20,
            child: _buildIllustration(illustrationColor),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Title and Menu
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            code,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            child: const Icon(
                              Icons.more_vert,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Students count
                Text(
                  '$students học viên',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIllustration(Color color) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: 10,
            right: 30,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 50,
            right: 10,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Main illustration - Book/Document
          Positioned(
            bottom: 10,
            right: 10,
            child: Transform.rotate(
              angle: 0.1,
              child: Container(
                width: 70,
                height: 90,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      height: 25,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Utensils
          Positioned(
            bottom: 30,
            right: 80,
            child: Transform.rotate(
              angle: 0.3,
              child: Container(
                width: 6,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.amber[300],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 35,
            right: 70,
            child: Transform.rotate(
              angle: -0.3,
              child: Container(
                width: 6,
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.amber[400],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
