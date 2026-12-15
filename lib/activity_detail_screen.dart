import 'package:flutter/material.dart';
import 'activity_model.dart';

class ActivityDetailScreen extends StatelessWidget {
  // ประกาศตัวแปรเพื่อรับข้อมูลจาก Constructor
  final Activity activity;

  const ActivityDetailScreen({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียดกิจกรรม')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ภาพประกอบ อัตราส่วน 16:9 เต็มความกว้างจอ
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.asset(
              activity.imagePath,
              fit: BoxFit.cover, // ครอบเต็มกรอบโดยไม่ยืดภาพ
              // ถ้ายังไม่มีไฟล์ภาพ แสดงพื้นสีพร้อมไอคอนแทน
              errorBuilder: (context, error, stackTrace) => Container(
                color: activity.statusColor.withValues(alpha: 0.15),
                child: Icon(activity.icon,
                    size: 80, color: activity.statusColor),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activity.title,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('รหัสกิจกรรม: ${activity.id}'),
                      const SizedBox(width: 12),
                      // ป้ายสถานะ สีตามสถานะ
                      Chip(
                        label: Text(activity.status),
                        labelStyle: const TextStyle(color: Colors.white),
                        backgroundColor: activity.statusColor,
                        side: BorderSide.none,
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(activity.description,
                      style: const TextStyle(fontSize: 16, height: 1.5)),
                ],
              ),
            ),
          ),
          // ปุ่มอยู่ด้านล่างสุดเสมอ
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                // ถอดหน้าจอนี้ออกจาก Stack เพื่อย้อนกลับ
                Navigator.pop(context);
              },
              child: const Text('กลับไปหน้ารายการ'),
            ),
          ),
        ],
      ),
    );
  }
}
