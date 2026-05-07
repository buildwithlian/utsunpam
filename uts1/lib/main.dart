import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Pertemuan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF673AB7),
          brightness: Brightness.light,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF311B92),
          ),
          titleMedium: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      home: const MeetingListPage(),
    );
  }
}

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
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Daftar Pertemuan',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF673AB7),
                      Color(0xFF512DA8),
                    ],
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.school_rounded,
                    size: 80,
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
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
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          leading: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: meeting.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              meeting.icon,
                              color: meeting.color,
                            ),
                          ),
                          title: Text(
                            'Pertemuan ${meeting.number}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade600,
                              letterSpacing: 1.2,
                            ),
                          ),
                          subtitle: Text(
                            meeting.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2D3142),
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.grey,
                          ),
                          onTap: () {
                            // Navigation logic could go here
                          },
                        ),
                      ),
                    ),
                  );
                },
                childCount: meetings.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
