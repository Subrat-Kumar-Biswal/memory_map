import 'package:flutter/material.dart';
import 'package:memory_map/routes/app_routes.dart';

class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key});

  @override
  State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  String _selectedYear = '2024';


  final List<String> _years = ['2024', '2023', '2022', '2021'];

  final List<Map<String, dynamic>> _memories = [
    {
      'month': 'May',
      'items': [
        {
          'title': 'Sunset at Marina Beach',
          'date': '12 May 2024',
          'mood': 'Happy',
          'moodEmoji': '😊',
          'image': 'lib/assets/images/img.png',
        },
      ],
    },
    {
      'month': 'Apr',
      'items': [
        {
          'title': 'First Salary',
          'date': '28 Apr 2024',
          'mood': 'Proud',
          'moodEmoji': '🤩',
          'image': 'lib/assets/images/img_1.png',
        },
      ],
    },
    {
      'month': 'Mar',
      'items': [
        {
          'title': 'College Fest',
          'date': '20 Mar 2024',
          'mood': 'Excited',
          'moodEmoji': '🤩',
          'image': 'lib/assets/images/img_2.png',
        },
      ],
    },
    {
      'month': 'Feb',
      'items': [
        {
          'title': 'Trip to Ooty',
          'date': '10 Feb 2024',
          'mood': 'Calm',
          'moodEmoji': '😌',
          'image': 'lib/assets/images/img.png',
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Timeline',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF151A4B),
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.filter_list, color: Colors.black87),
                  ),
                ],
              ),
            ),

            /// YEAR TABS
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _years.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final isSelected = _selectedYear == _years[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedYear = _years[index];
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF6C4BFF)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF6C4BFF)
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: Text(
                        _years[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// TIMELINE LIST
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 100),
                itemCount: _memories.length,
                itemBuilder: (context, index) {
                  return _buildMonthSection(_memories[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthSection(Map<String, dynamic> monthData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// MONTH LABEL
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            monthData['month'] as String,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF151A4B),
            ),
          ),
        ),

        /// MEMORIES
        ...(monthData['items'] as List).map((memory) => _buildMemoryCard(memory)),
      ],
    );
  }

  Widget _buildMemoryCard(Map<String, dynamic> memory) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.memoryDetail);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          children: [
            /// TIMELINE DOT AND LINE
            Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF6C4BFF),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 2,
                  height: 60,
                  color: Colors.grey.shade300,
                ),
              ],
            ),

            const SizedBox(width: 16),

            /// MEMORY CARD
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        memory['image'] as String,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            memory['title'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            memory['date'] as String,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3EDFF),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${memory['moodEmoji']} ${memory['mood']}',
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}
