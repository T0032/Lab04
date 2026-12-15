import 'package:flutter/material.dart';

class Activity {
  final String id;
  final String title;
  final String status;
  final String description; // คำอธิบายกิจกรรม
  final IconData icon; // ไอคอนด้านหน้ารายการ
  final String imagePath; // ภาพประกอบในหน้ารายละเอียด

  Activity({
    required this.id,
    required this.title,
    required this.status,
    required this.description,
    required this.icon,
    required this.imagePath,
  });

  // สีตามสถานะ ใช้กับไอคอนและป้ายสถานะ
  Color get statusColor {
    switch (status) {
      case 'Approved':
        return Colors.green;
      case 'Pending':
        return Colors.orange;
      case 'Rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

// สร้างข้อมูลจำลองสำหรับทดสอบ (5 กิจกรรม)
final List<Activity> mockActivities = [
  Activity(
    id: '1',
    title: 'Leadership Camp 2025',
    status: 'Approved',
    description: 'ค่ายพัฒนาภาวะผู้นำ ฝึกการทำงานเป็นทีม การสื่อสาร '
        'และการตัดสินใจผ่านกิจกรรมกลางแจ้ง',
    icon: Icons.groups,
    imagePath: 'assets/images/activity_1.png',
  ),
  Activity(
    id: '2',
    title: 'AI Workshop',
    status: 'Pending',
    description: 'เวิร์กช็อปเรียนรู้พื้นฐานปัญญาประดิษฐ์ '
        'และลงมือสร้างโมเดลแรกด้วยตัวเอง',
    icon: Icons.smart_toy,
    imagePath: 'assets/images/activity_2.png',
  ),
  Activity(
    id: '3',
    title: 'Volunteer Project',
    status: 'Rejected',
    description: 'โครงการจิตอาสาพัฒนาชุมชน ทาสีโรงเรียน '
        'และจัดกิจกรรมให้เด็กในพื้นที่',
    icon: Icons.volunteer_activism,
    imagePath: 'assets/images/activity_3.png',
  ),
  Activity(
    id: '4',
    title: 'Coding Hackathon',
    status: 'Approved',
    description: 'แข่งขันพัฒนาแอปพลิเคชันภายใน 24 ชั่วโมง '
        'ร่วมกับเพื่อนต่างคณะ',
    icon: Icons.code,
    imagePath: 'assets/images/activity_4.png',
  ),
  Activity(
    id: '5',
    title: 'Green Campus Day',
    status: 'Pending',
    description: 'กิจกรรมปลูกต้นไม้และคัดแยกขยะ '
        'เพื่อสร้างมหาวิทยาลัยสีเขียว',
    icon: Icons.park,
    imagePath: 'assets/images/activity_5.png',
  ),
];
