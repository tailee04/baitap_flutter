import 'package:flutter/material.dart';

class Exercise3Page extends StatefulWidget {
  const Exercise3Page({Key? key}) : super(key: key);

  @override
  State<Exercise3Page> createState() => _Exercise4PageState();
}

class _Exercise4PageState extends State<Exercise3Page> {
  final List<Map<String, dynamic>> hotels = [
    {
      'name': 'aNhill Boutique',
      'rating': 9.5,
      'ratingText': 'Xuất sắc',
      'reviews': 95,
      'location': 'Huế',
      'distance': '0,6km',
      'roomType': '1 suite riêng tư',
      'beds': '1 giường',
      'price': 109,
      'hasBreakfast': true,
      'label': 'Bao bữa sáng',
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
      'isFavorite': false,
    },
    {
      'name': 'An Nam Hue Boutique',
      'rating': 9.2,
      'ratingText': 'Tuyệt hào',
      'reviews': 34,
      'location': 'Cư Chính',
      'distance': '0,9km',
      'roomType': '1 phòng khách sạn',
      'beds': '1 giường',
      'price': 20,
      'hasBreakfast': true,
      'label': 'Bao bữa sáng',
      'image':
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=400',
      'isFavorite': false,
    },
    {
      'name': 'Huế Jade Hill Villa',
      'rating': 8.0,
      'ratingText': 'Rất tốt',
      'reviews': 1,
      'location': 'Cư Chính',
      'distance': '1,3km',
      'roomType': '1 biệt thự nguyên căn',
      'area': '1.000 m²',
      'beds': '4 giường',
      'sleeps': '3 phòng ngủ',
      'bathrooms': '1 phòng khách',
      'toilets': '3 phòng tắm',
      'price': 285,
      'hasBreakfast': false,
      'warning': 'Chỉ còn 1 căn với giá này trên Booking.com',
      'unavailable': 'Không còn thanh toán trước',
      'image':
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=400',
      'isFavorite': false,
    },
    {
      'name': 'Em Villa',
      'rating': 8.5,
      'ratingText': 'Rất tốt',
      'reviews': 12,
      'location': 'Thủy Biều',
      'distance': '2,1km',
      'roomType': '1 biệt thự nguyên căn',
      'area': '800 m²',
      'beds': '3 giường',
      'sleeps': '2 phòng ngủ',
      'bathrooms': '1 phòng khách',
      'toilets': '2 phòng tắm',
      'price': 180,
      'hasBreakfast': true,
      'label': 'Bao bữa sáng',
      'image':
          'https://images.unsplash.com/photo-1602343168117-bb8ffe3e2e9f?w=400',
      'isFavorite': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF003B95),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Xung quanh vị trí hiện tại',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            Text(
              '23 thg 10 – 24 thg 10',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.wifi, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter buttons
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                _buildFilterChip('Sắp xếp', Icons.swap_vert),
                const SizedBox(width: 12),
                _buildFilterChip('Lọc', Icons.tune),
                const SizedBox(width: 12),
                _buildFilterChip('Bản đồ', Icons.map_outlined),
              ],
            ),
          ),

          // Results count
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Text(
              '${hotels.length * 189} chỗ nghỉ',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // Hotel list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: hotels.length,
              itemBuilder: (context, index) {
                return _buildHotelCard(hotels[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: Colors.black87),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildHotelCard(Map<String, dynamic> hotel, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with label
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
                child: Image.network(
                  hotel['image'],
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.hotel, size: 60, color: Colors.grey),
                      ),
                    );
                  },
                ),
              ),
              if (hotel['hasBreakfast'])
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF008009),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      hotel['label'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      hotel['isFavorite'] = !hotel['isFavorite'];
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      hotel['isFavorite']
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: hotel['isFavorite'] ? Colors.red : Colors.black87,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Hotel info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and rating
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        hotel['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Stars
                Row(
                  children: List.generate(5, (index) {
                    return const Icon(
                      Icons.star,
                      color: Color(0xFFFFB700),
                      size: 16,
                    );
                  }),
                ),

                const SizedBox(height: 8),

                // Rating badge and text
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF003B95),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        hotel['rating'].toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${hotel['ratingText']} · ${hotel['reviews']} đánh giá',
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Location
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${hotel['location']} · Cách bạn ${hotel['distance']}',
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Room details
                Text(
                  '${hotel['roomType']}: ${hotel['beds']}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),

                if (hotel['area'] != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    '${hotel['area']} • ${hotel['sleeps']} • ${hotel['bathrooms']} • ${hotel['toilets']}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],

                const SizedBox(height: 12),

                // Price
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Đã bao gồm thuế và phí',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      'US\$${hotel['price']}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),

                // Warning or unavailable
                if (hotel['warning'] != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    hotel['warning'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFD32F2F),
                    ),
                  ),
                ],

                if (hotel['unavailable'] != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    hotel['unavailable'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFD32F2F),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
