// dart:convert (jsonDecode) และ dart:io (File) จะถูกใช้เมื่อทำ TODO(2) และ TODO(3) — ลบบรรทัด ignore นี้ได้เมื่อทำเสร็จ
// ignore_for_file: unused_import
import 'dart:convert';
import 'dart:io';

import 'product.dart';

// สำหรับมือใหม่: ไฟล์นี้อ่านไฟล์ข้อมูล (TODO 3) แล้วแปลงข้อความ JSON เป็น List<Product> (TODO 2)
//   - onSkip = ฟังก์ชันที่ผู้เรียกส่งมา (callback) เพื่อรับ "เหตุผล" ของรายการที่ข้าม
//   - ชนิดมี ? (Function(...)?) = ไม่ส่งมาก็ได้ จึงเรียกด้วย onSkip?.call(...) แทน onSkip(...)
//
/// แปลงข้อความ JSON (ต้องเป็น array) เป็นรายการ Product
/// รายการที่ผิดรูปแบบให้ "ข้าม" และเรียก onSkip(เหตุผล) หนึ่งครั้งต่อรายการ
List<Product> parseProducts(
  String jsonText, {
  void Function(String reason)? onSkip,
}) {
  // TODO(2): jsonDecode → ตรวจว่าเป็น List → วนทีละรายการ
  //   รายการที่ไม่ใช่ Map<String, dynamic> หรือ Product.fromJson throw FormatException
  //   → ข้าม และเรียก onSkip?.call('เหตุผล')
  // มือใหม่: บรรทัด throw ด้านล่างคือ "ที่ว่าง" — เขียนโค้ดของ TODO(2) แล้วลบบรรทัดนี้ทิ้ง
  throw UnimplementedError('TODO(2) parseProducts');
}

/// อ่านไฟล์แบบ asynchronous แล้วแปลงด้วย parseProducts
Future<List<Product>> loadProducts(
  String path, {
  void Function(String reason)? onSkip,
}) async {
  // TODO(3): อ่านไฟล์ด้วย await File(path).readAsString() แล้วส่งต่อให้ parseProducts
  // มือใหม่: await = รอให้อ่านไฟล์เสร็จก่อน แล้วค่อยส่งข้อความต่อ (ใช้ได้เพราะฟังก์ชันนี้เขียน async)
  throw UnimplementedError('TODO(3) loadProducts');
}
