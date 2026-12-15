# Lab04 – Bottom Navigation และ Route Stack (แอปบันทึกกิจกรรม)

ฝึกปฏิบัติการ 04 รายวิชาการพัฒนาแอปพลิเคชันบนอุปกรณ์เคลื่อนที่ (Flutter)

- Bottom Navigation 3 แท็บ (กิจกรรม / ทักษะ / โปรไฟล์) ใช้ `IndexedStack` รักษาสถานะ
- หน้ารายการกิจกรรม 5 รายการ กดแล้ว `Navigator.push` ไปหน้ารายละเอียดพร้อมส่งข้อมูล
- หน้ารายละเอียดมีภาพประกอบ และปุ่ม `Navigator.pop` กลับหน้ารายการ

## โครงสร้าง
```
lib/
├── main.dart
├── activity_model.dart
├── main_tab_screen.dart
├── activity_list_screen.dart
└── activity_detail_screen.dart
assets/images/     ภาพประกอบกิจกรรม activity_1.png – activity_5.png
docs/              ภาพหน้าจอผลการทดลอง (PDF)
```

## วิธีรัน
```bash
flutter pub get
flutter run
```
