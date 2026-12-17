# S02 Lab 2.2 — SriFarm produce price calculator (starter)

**ผู้จัดทำ:** นางสาว อภิญา ไบลากวน  
**รหัสนักศึกษา:** 167404910026

โปรแกรม Dart แบบ command line (ไม่ใช้ Flutter) โหลดข้อมูลผลผลิตจาก `data/products.json`
แล้วกรอง เรียง และคิดราคา (ราคาปกติ/ราคาสมาชิก) เป็นสตางค์

```
dart pub get        # ดาวน์โหลด package test และ lints (ครั้งแรกครั้งเดียว)
dart test           # self-check: ตอนเริ่มต้นจะไม่ผ่าน 28 ข้อ (ปกติ)
dart analyze        # ตรวจโค้ด ต้องได้ No issues found!
dart run            # รันรายงาน (หมวด fruit)   หรือ  dart run bin/s02_price_calculator.dart herb
dart run bin/s02_price_calculator.dart --save run-output.txt   # บันทึกรายงานเป็นไฟล์ UTF-8 (ใช้ส่งงาน)
```

- คำสั่ง `dart` มากับ Flutter อยู่แล้ว (Windows: `flutter\bin\dart.bat`) ถ้าขึ้น "dart is not recognized" ให้ตรวจ Path ตาม Lab 1.1
- ต้องรันทุกคำสั่งในโฟลเดอร์นี้ (ที่มี `pubspec.yaml`) เพราะโปรแกรมและ test เปิดไฟล์ `data/products.json` แบบ relative path
- ทำ TODO(1)–(5) ตามใบงาน `S02-Lab2.2-PriceCalculator-Sheet.docx`
- **ห้ามแก้** ไฟล์ใน `test/` และ `data/` (ผู้สอนจะใช้ไฟล์ต้นฉบับตรวจซ้ำ)
- `data/products.json` มี 30 รายการ ในนั้นมีข้อมูลเสีย **จงใจ 3 รายการ** ที่โปรแกรมต้องข้าม

## สำหรับมือใหม่: อ่านโปรเจกต์นี้อย่างไร

| ไฟล์/โฟลเดอร์ | คืออะไร |
|---|---|
| `pubspec.yaml` | "บัตรประจำตัว" ของโปรเจกต์: ชื่อ รุ่น Dart และแพ็กเกจที่ใช้ (`dart pub get` อ่านไฟล์นี้) |
| `data/products.json` | ข้อมูลสินค้า 30 รายการแบบ JSON (ห้ามแก้) |
| `lib/src/product.dart` | แม่แบบสินค้า `Product` + `Product.fromJson` — **TODO(1)** |
| `lib/src/loader.dart` | อ่านไฟล์และแปลง JSON เป็นรายการสินค้า — **TODO(2)–(3)** |
| `lib/src/pricing.dart` | กรอง เรียง และคิดเงินเป็นสตางค์ — **TODO(4)–(5)** |
| `bin/s02_price_calculator.dart` | จุดเริ่มโปรแกรม (`dart run`) ให้มาแล้ว ไม่ต้องแก้ |
| `test/selfcheck_test.dart` | ผู้ตรวจอัตโนมัติ (`dart test`) ห้ามแก้ |

- ทำทีละ TODO แล้วรัน `dart test` — ชื่อ test ขึ้นต้นด้วย `TODO(n)` บอกว่าข้อไหนยังไม่ผ่าน
- `UnimplementedError: TODO(n) ...` = ยังไม่ได้เขียน TODO นั้น (ปกติของ starter) เขียนเสร็จแล้วลบบรรทัด `throw UnimplementedError(...)` ทิ้ง
- คอมเมนต์ `///` เหนือฟังก์ชันคือสเปก (ฟังก์ชันต้องทำอะไร) ส่วน `//` ที่ขึ้นต้นด้วย "มือใหม่:" คือคำอธิบายเพิ่ม

## สะท้อนคิด (ตอบต่อท้ายไฟล์นี้ก่อนส่ง)

1. ทำไมต้องคิดเงินเป็นสตางค์ (int) แทน double — ยกตัวอย่างตัวเลขจากแล็บนี้
2. ถ้า products.json มาจาก API จริง ข้อมูลเสียแบบไหนอีกที่อาจเจอ และโค้ดของคุณรับมือได้ไหม
3. TODO ข้อไหนยากที่สุด แก้อย่างไร
