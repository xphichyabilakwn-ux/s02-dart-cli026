// สำหรับมือใหม่: ไฟล์นี้คือจุดเริ่มของโปรแกรม (main) ให้มาแล้ว ไม่ต้องแก้ — รันด้วย dart run
// ลำดับ: อ่านตัวเลือก --save → โหลดสินค้า (TODO 2–3) → กรองและเรียง (TODO 4) → คิดราคาคำสั่งซื้อ (TODO 5) → พิมพ์รายงาน
// ถ้า TODO ยังไม่ครบ จะขึ้น 'ยังทำไม่เสร็จ: TODO(n) ...' แทนรายงาน (ปกติ)
//
import 'dart:io';

import 'package:s02_price_calculator/s02_price_calculator.dart';

/// dart run                                        → รายงานหมวด fruit
/// dart run bin/s02_price_calculator.dart herb     → รายงานหมวด herb
/// dart run bin/s02_price_calculator.dart --save run-output.txt
///   → พิมพ์รายงานและบันทึกเป็นไฟล์ UTF-8 ด้วย (ไม่ขึ้นกับ encoding ของ terminal)
Future<void> main(List<String> args) async {
  final rest = [...args];
  String? savePath;
  final i = rest.indexOf('--save');
  if (i >= 0) {
    savePath = i + 1 < rest.length ? rest[i + 1] : 'run-output.txt';
    rest.removeRange(i, i + 1 < rest.length ? i + 2 : i + 1);
  }
  final category = rest.isNotEmpty ? rest.first : 'fruit';
  final report = StringBuffer();
  void out(String line) {
    print(line);
    report.writeln(line);
  }

  // skipped.add ถูกส่งเป็น onSkip: ทุกครั้งที่ข้ามรายการเสีย เหตุผลจะถูกเก็บในลิสต์นี้
  final skipped = <String>[];
  try {
    final products = await loadProducts(
      'data/products.json',
      onSkip: skipped.add,
    );
    out('SriFarm price calculator');
    out(
      'โหลดสินค้าได้ ${products.length} รายการ (ข้ามข้อมูลเสีย ${skipped.length} รายการ)',
    );
    for (final reason in skipped) {
      out('  ข้าม → $reason');
    }

    final list = sortedByPrice(byCategory(products, category));
    out('\nหมวด $category เรียงราคาจากถูกไปแพง (${list.length} รายการ):');
    for (final p in list) {
      out('  $p');
    }

    // สร้าง Map จาก id → Product (collection-for) เพื่อหยิบสินค้าตาม id มาทำคำสั่งซื้อตัวอย่าง
    final byId = {for (final p in products) p.id: p};
    final order = [
      OrderLine(byId['P003']!, 2.5), // ลองกอง 2.5 kg
      OrderLine(byId['P023']!, 3), // ถั่วฝักยาว 3 กำ
      OrderLine(byId['P026']!, 1.5), // กล้วยเล็บมือนาง 1.5 kg
    ];
    out(
      '\nตัวอย่างคำสั่งซื้อ: ลองกอง 2.5 kg, ถั่วฝักยาว 3 กำ, กล้วยเล็บมือนาง 1.5 kg',
    );
    out('  ราคาปกติ  ${formatBaht(orderTotalSatang(order))} บาท');
    out(
      '  ราคาสมาชิก ${formatBaht(orderTotalSatang(order, member: true))} บาท',
    );
    if (savePath != null) {
      try {
        await File(savePath).writeAsString(report.toString()); // UTF-8
        print('\nบันทึกรายงานลง $savePath แล้ว');
      } on FileSystemException catch (e) {
        stderr.writeln(
          'บันทึกไฟล์รายงานไม่ได้: ${e.path ?? savePath} (${e.osError?.message ?? e.message}) '
          '— ตรวจว่าโฟลเดอร์มีอยู่และไม่ได้เปิดไฟล์ค้างไว้ในโปรแกรมอื่น',
        );
        exitCode = 3;
      }
    }
  } on UnimplementedError catch (e) {
    stderr.writeln('ยังทำไม่เสร็จ: ${e.message}');
    exitCode = 1;
  } on FileSystemException catch (e) {
    stderr.writeln(
      'เปิดไฟล์ไม่ได้: ${e.path} — ต้องรันจากโฟลเดอร์โปรเจกต์ (ที่มี pubspec.yaml)',
    );
    exitCode = 2;
  }
}
