import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),

                      /// HEADER
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Good Morning,\nAarav! ☀️",
                                  style: TextStyle(
                                    fontSize: 34,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF151A4B),
                                    height: 1.2,
                                  ),
                                ),

                                SizedBox(height: 12),

                                Text(
                                  "What memory will you\ncreate today?",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black54,
                                    height: 1.6,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.notifications_none,
                                  color: Colors.black87,
                                ),
                              ),

                              const SizedBox(width: 12),

                              const CircleAvatar(
                                radius: 24,
                                backgroundImage: AssetImage(
                                  'lib/assets/images/img.png',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// MEMORY CARD
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Your Memory Map",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF151A4B),
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  const Text(
                                    "32 Memories",
                                    style: TextStyle(color: Colors.black54),
                                  ),

                                  const SizedBox(height: 20),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 22,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE9E0FF),
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: const Text(
                                      "View Map",
                                      style: TextStyle(
                                        color: Color(0xFF6C4BFF),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            ClipRRect(
                              borderRadius: BorderRadius.circular(22),
                              child: Image.asset(
                                'lib/assets/images/img.png',
                                width: 120,
                                height: 95,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 35),

                      /// RECENT HEADER
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Recent Memories",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "See All",
                            style: TextStyle(
                              color: Color(0xFF6C4BFF),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// MEMORY LIST
                      SizedBox(
                        height: 220,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            memoryCard(
                              image: 'lib/assets/images/img.png',
                              title: 'Sunset at Beach',
                              date: '12 May 2024',
                            ),

                            memoryCard(
                              image: 'lib/assets/images/img_1.png',
                              title: 'First Salary',
                              date: '28 Apr 2024',
                            ),

                            memoryCard(
                              image: 'lib/assets/images/img_2.png',
                              title: 'Friends Trip',
                              date: '15 Apr 2024',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// STATS
                      Row(
                        children: [
                          Expanded(
                            child: statsCard(
                              title: "Memory Streak",
                              value: "12 Days",
                              emoji: "🔥",
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(child: moodCard()),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      /// SIMPLE NAVBAR
      bottomNavigationBar: Container(
        height: 80,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            bottomItem(Icons.home_rounded, "Home", true),

            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/map');
              },
              child: bottomItem(Icons.map_outlined, "Map", false),
            ),

            Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                color: Color(0xFF6C4BFF),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 30),
            ),

            bottomItem(Icons.show_chart_rounded, "Timeline", false),

            bottomItem(Icons.person_outline_rounded, "Profile", false),
          ],
        ),
      ),
    );
  }
}

Widget bottomItem(IconData icon, String title, bool active) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(
        icon,
        color: active ? const Color(0xFF6C4BFF) : Colors.grey.shade400,
      ),

      const SizedBox(height: 4),

      Text(
        title,
        style: TextStyle(
          fontSize: 12,
          color: active ? const Color(0xFF6C4BFF) : Colors.grey.shade500,
        ),
      ),
    ],
  );
}

Widget statsCard({
  required String title,
  required String value,
  required String emoji,
}) {
  return Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.black54, fontSize: 13),
        ),

        const SizedBox(height: 14),

        Row(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color(0xFF151A4B),
              ),
            ),

            const Spacer(),

            Text(emoji, style: const TextStyle(fontSize: 24)),
          ],
        ),
      ],
    ),
  );
}

Widget moodCard() {
  return Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "This Week Mood",
          style: TextStyle(color: Colors.black54, fontSize: 13),
        ),

        const SizedBox(height: 18),

        Row(
          children: [
            Expanded(
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(width: 10),

            const Text("🙂", style: TextStyle(fontSize: 22)),
          ],
        ),
      ],
    ),
  );
}

Widget memoryCard({
  required String image,
  required String title,
  required String date,
}) {
  return Container(
    width: 145,
    margin: const EdgeInsets.only(right: 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(image, height: 145, width: 145, fit: BoxFit.cover),
        ),

        const SizedBox(height: 12),

        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),

        const SizedBox(height: 6),

        Text(date, style: const TextStyle(color: Colors.black45, fontSize: 13)),
      ],
    ),
  );
}
