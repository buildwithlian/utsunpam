import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF673AB7),
          brightness: Brightness.light,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const MeetingListPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: SalomonBottomBar(
            currentIndex: _currentIndex,
            onTap: (i) => setState(() => _currentIndex = i),
            items: [
              SalomonBottomBarItem(
                icon: const Icon(Icons.list_alt_rounded),
                title: const Text("Pertemuan"),
                selectedColor: const Color(0xFF673AB7),
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.person_outline_rounded),
                title: const Text("Profile"),
                selectedColor: Colors.pink,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- SOAL 1: MEETING LIST ---
class Meeting {
  final int number;
  final String title;
  final IconData icon;
  final Color color;

  Meeting({
    required this.number,
    required this.title,
    required this.icon,
    required this.color,
  });
}

class MeetingListPage extends StatelessWidget {
  const MeetingListPage({super.key});

  List<Meeting> get meetings => [
        Meeting(
          number: 1,
          title: 'Pengenalan tata tertib kelas',
          icon: Icons.gavel_rounded,
          color: Colors.blue.shade700,
        ),
        Meeting(
          number: 2,
          title: 'User Interface (UI)',
          icon: Icons.dashboard_customize_rounded,
          color: Colors.purple.shade700,
        ),
        Meeting(
          number: 3,
          title: 'User Interface (Lanjutan)',
          icon: Icons.layers_rounded,
          color: Colors.indigo.shade700,
        ),
        Meeting(
          number: 4,
          title: 'Toast dan Alert',
          icon: Icons.notifications_active_rounded,
          color: Colors.orange.shade800,
        ),
        Meeting(
          number: 5,
          title: 'List View',
          icon: Icons.view_list_rounded,
          color: Colors.teal.shade700,
        ),
        Meeting(
          number: 6,
          title: 'Check Box',
          icon: Icons.check_box_rounded,
          color: Colors.green.shade700,
        ),
        Meeting(
          number: 7,
          title: 'Radio Button',
          icon: Icons.radio_button_checked_rounded,
          color: Colors.pink.shade700,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 180.0,
          floating: false,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text(
              'Daftar Pertemuan',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF673AB7), Color(0xFF512DA8)],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Icon(
                      Icons.school_rounded,
                      size: 150,
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final meeting = meetings[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: meeting.color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(meeting.icon, color: meeting.color),
                      ),
                      title: Text(
                        'Pertemuan ${meeting.number}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      subtitle: Text(
                        meeting.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3142),
                        ),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios_rounded,
                          size: 16, color: Colors.grey.shade400),
                    ),
                  ),
                );
              },
              childCount: meetings.length,
            ),
          ),
        ),
      ],
    );
  }
}

// --- SOAL 3: PROFILE PAGE ---
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 250,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF673AB7), Color(0xFFF8F9FE)],
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 80,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: Color(0xFFF3E5F5),
                      child: Icon(
                        Icons.person_rounded,
                        size: 80,
                        color: Color(0xFF673AB7),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Diza Lian Veliza',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3142),
            ),
          ),
          const Text(
            'Mobile Application Developer',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                _buildProfileItem(
                  icon: Icons.badge_outlined,
                  label: 'NIM',
                  value: '241011701117',
                  color: Colors.blue,
                ),
                const SizedBox(height: 16),
                _buildProfileItem(
                  icon: Icons.class_outlined,
                  label: 'Kelas',
                  value: '04SIFE008',
                  color: Colors.orange,
                ),
                const SizedBox(height: 16),
                _buildProfileItem(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: 'diza.lian@student.ac.id',
                  color: Colors.teal,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3142),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
