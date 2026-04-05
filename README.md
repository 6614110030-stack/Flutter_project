# MedPocket — สมุดยาและสุขภาพอัจฉริยะ

## ฟีเจอร์หลัก
- สแกนฉลากยา/ใบสั่งแพทย์ด้วย Google ML Kit
- วิเคราะห์ข้อมูลยาด้วย Gemini API (ภาษาไทย)
- จัดการรายการยาและสุขภาพแบบ Offline-first (Isar DB)
- ค้นหาข้อมูลยาเพิ่มเติมจาก OpenFDA API
- สลับ Dark/Light Mode (SharedPreferences)

## สถาปัตยกรรม
- Clean Architecture (3 Layers)
- State Management: flutter_bloc
- Dependency Injection: get_it
- Local DB: Isar, Hive
- Networking: dio + interceptors
- Routing: auto_route
- Animation: AnimatedContainer, Hero
- Testing: mocktail, flutter_test, integration_test

## การตั้งค่า
1. สร้างไฟล์ `.env` ใส่ API Key
2. รัน `flutter pub get`
3. รัน `flutter pub run build_runner build --delete-conflicting-outputs`
4. รันแอป: `flutter run`

## ทดสอบ
- Unit, Widget, Integration Test ครบ

## License
MIT
