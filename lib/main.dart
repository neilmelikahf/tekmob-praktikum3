import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Classroom',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E88E5)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedTab = 0;

  final List<String> tabs = ['Stream', 'Classwork', 'People'];

  final List<Map<String, String>> upNextItems = [
    {
      'avatar': 'A',
      'title': 'Assignment 1',
      'description': 'Kerjakan layout Flutter sederhana dan kirim sebelum Jumat.',
      'status': 'Due tomorrow',
    },
    {
      'avatar': 'Q',
      'title': 'Quiz Review',
      'description': 'Baca ulang materi Row, Column, dan Expanded untuk diskusi kelas.',
      'status': 'Posted today',
    },
    {
      'avatar': 'P',
      'title': 'Project Reminder',
      'description': 'Lengkapi tampilan kartu list dan rapikan warna komponen.',
      'status': 'Materials added',
    },
    {
      'avatar': 'D',
      'title': 'Design Challenge',
      'description': 'Buat desain UI untuk 3 halaman aplikasi mobile dengan Figma.',
      'status': 'Due in 3 days',
    },
    {
      'avatar': 'C',
      'title': 'Code Review Task',
      'description': 'Review kode teman dan berikan feedback konstruktif untuk improvement.',
      'status': 'In progress',
    },
    {
      'avatar': 'M',
      'title': 'Mid-term Project',
      'description': 'Implementasikan aplikasi todo dengan database dan state management.',
      'status': 'Due next week',
    },
    {
      'avatar': 'R',
      'title': 'Reading Assignment',
      'description': 'Baca dokumentasi Flutter tentang responsive design dan adaptive UI.',
      'status': 'Posted 2 days ago',
    },
    {
      'avatar': 'T',
      'title': 'Test Practice',
      'description': 'Latihan soal pilihan ganda tentang widget lifecycle dan state management.',
      'status': 'Available now',
    },
    {
      'avatar': 'L',
      'title': 'Lab Session',
      'description': 'Praktek pemrograman dengan fokus pada AnimatedBuilder dan Transitions.',
      'status': 'Tomorrow 10 AM',
    },
    {
      'avatar': 'F',
      'title': 'Final Project',
      'description': 'Proposal dan timeline untuk proyek akhir semester harus sudah dikumpulkan.',
      'status': 'Due Friday',
    },
    {
      'avatar': 'G',
      'title': 'Group Discussion',
      'description': 'Diskusi kelompok tentang best practices Flutter dan code optimization.',
      'status': 'Posted today',
    },
    {
      'avatar': 'E',
      'title': 'Extra Tutorial',
      'description': 'Video tutorial tentang Firebase integration dan cloud database setup.',
      'status': 'Available',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header Section
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFF1E88E5), const Color(0xFF1565C0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                              width: 1.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.school,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          'Flutter Classroom',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.more_vert, color: Colors.white),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Title and Subtitle
                const Text(
                  'Praktikum 3',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Layouting & Styling dengan Flutter',
                  style: TextStyle(
                    color: Color(0xFFB3E5FC),
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 20),
                // Tab Buttons
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      tabs.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: _buildTabButton(
                          label: tabs[index],
                          isSelected: _selectedTab == index,
                          onTap: () {
                            setState(() {
                              _selectedTab = index;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content Section
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // "Up next" Label
                const Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Up Next',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF212121),
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                // List Items
                ...List.generate(
                  upNextItems.length,
                  (index) => _buildListItem(
                    upNextItems[index],
                    index,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? const Color(0xFF1E88E5) : Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 13,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }

  Widget _buildListItem(Map<String, String> item, int index) {
    final avatarColors = [
      const Color(0xFF455A64),
      const Color(0xFF1976D2),
      const Color(0xFF388E3C),
      const Color(0xFFF57C00),
      const Color(0xFF7B1FA2),
      const Color(0xFFC62828),
      const Color(0xFF00796B),
      const Color(0xFF283593),
      const Color(0xFFC2185B),
      const Color(0xFFFBC02D),
      const Color(0xFF0097A7),
      const Color(0xFF689F38),
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
        border: Border.all(
          color: const Color(0xFFEEEEEE),
          width: 0.5,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: avatarColors[index],
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: avatarColors[index].withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item['avatar']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item['title']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF212121),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE3F2FD),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item['status']!,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1976D2),
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item['description']!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF616161),
                          height: 1.4,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 14),
                      // Action Buttons
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.task_alt, size: 16),
                            label: const Text('View task'),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFF1976D2),
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 28),
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          TextButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.comment, size: 16),
                            label: const Text('Comment'),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFF757575),
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 28),
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                                letterSpacing: 0.2,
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
      ),
    );
  }
}
