import 'package:flutter/material.dart';
import 'activity_list_screen.dart';

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int _currentIndex = 0; // ตัวแปรเก็บตำแหน่งแท็บปัจจุบัน

  // กำหนดหน้าจอของแต่ละแท็บ
  final List<Widget> _pages = const [
    ActivityListScreen(), // แท็บ 0: กิจกรรม
    Center(child: Text('หน้าทักษะ (Skills)')), // แท็บ 1: ทักษะ
    Center(child: Text('หน้าโปรไฟล์ (Profile)')), // แท็บ 2: โปรไฟล์
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ใช้ IndexedStack เพื่อรักษาสถานะ (State) ของแต่ละหน้าไว้
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // สลับหน้าจอเมื่อกดแท็บ
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'กิจกรรม'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'ทักษะ'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'โปรไฟล์'),
        ],
      ),
    );
  }
}
