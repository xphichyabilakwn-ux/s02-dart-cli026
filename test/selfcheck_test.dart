// Self-check ของ Lab 2.2 — ห้ามแก้ไฟล์นี้ (ผู้สอนจะใช้ไฟล์ต้นฉบับตรวจซ้ำ)
// รัน: dart test   (ต้องอยู่ในโฟลเดอร์ที่มี pubspec.yaml)
//
// สำหรับมือใหม่: ไฟล์นี้คือ "ผู้ตรวจอัตโนมัติ" ของแล็บ อ่านได้แต่ห้ามแก้
//   - group('TODO(n) ...') = กลุ่ม test ของ TODO ข้อนั้น · test('...') = 1 ข้อ ชื่อบอกว่าตรวจอะไร
//   - expect(ค่าจริง, ค่าที่ต้องได้) ไม่ตรง → test ไม่ผ่าน แล้วพิมพ์ Expected / Actual ให้เทียบ
//   - throwsFormatException = ต้อง throw FormatException (โค้ดที่ตรวจจึงห่อด้วย () => ...)
//   - ผลรวมบรรทัดท้าย: +29 = ผ่าน 29 ข้อ · -1 = ไม่ผ่าน 1 ข้อ · รันเฉพาะกลุ่ม: dart test -n "Product.fromJson"
import 'dart:io';

import 'package:s02_price_calculator/s02_price_calculator.dart';
import 'package:test/test.dart';

Map<String, dynamic> valid() => {
  'id': 'T001',
  'name': 'มังคุด',
  'category': 'fruit',
  'unit': 'kg',
  'pricePerUnit': 65.5,
  'stock': 10,
  'farmerProvince': 'ตรัง',
  'memberDiscountPercent': 5,
};

Product p(
  String id,
  double price, {
  String category = 'fruit',
  int discount = 0,
}) => Product(
  id: id,
  name: id,
  category: category,
  unit: 'kg',
  pricePerUnit: price,
  memberDiscountPercent: discount,
);

void main() {
  group('TODO(1) Product.fromJson', () {
    test('อ่านข้อมูลครบทุกช่อง', () {
      final x = Product.fromJson(valid());
      expect(
        [x.id, x.name, x.category, x.unit],
        ['T001', 'มังคุด', 'fruit', 'kg'],
      );
      expect(x.pricePerUnit, 65.5);
      expect([x.stock, x.memberDiscountPercent], [10, 5]);
      expect(x.farmerProvince, 'ตรัง');
    });
    test(
      'pricePerUnit เป็นจำนวนเต็มใน JSON (เช่น 150) ต้องได้ double 150.0',
      () {
        final x = Product.fromJson(valid()..['pricePerUnit'] = 150);
        expect(x.pricePerUnit, isA<double>());
        expect(x.pricePerUnit, 150.0);
      },
    );
    test('ช่องที่ไม่บังคับหายไป → ใช้ค่าเริ่มต้น (stock 0, จังหวัด ไม่ระบุ, ส่วนลด 0)', () {
      final m = valid()
        ..['name'] = ' มังคุด '
        ..remove('stock')
        ..remove('farmerProvince')
        ..remove('memberDiscountPercent');
      final x = Product.fromJson(m);
      expect([x.stock, x.memberDiscountPercent], [0, 0]);
      expect(x.farmerProvince, 'ไม่ระบุ');
      expect(x.name, 'มังคุด', reason: 'name ต้องเก็บค่าที่ trim() แล้ว');
    });
    final bad = <String, List<Map<String, dynamic>>>{
      'ไม่มี pricePerUnit': [valid()..remove('pricePerUnit')],
      'pricePerUnit เป็นข้อความ "45 บาท"': [
        valid()..['pricePerUnit'] = '45 บาท',
      ],
      'pricePerUnit ติดลบ': [valid()..['pricePerUnit'] = -5],
      'name เป็น null': [valid()..['name'] = null],
      'name เป็นข้อความว่าง': [valid()..['name'] = '  '],
      'ไม่มี id': [valid()..remove('id')],
      'unit "หวี" (รับเฉพาะ kg/กำ/ลูก)': [valid()..['unit'] = 'หวี'],
      'category "meat"': [valid()..['category'] = 'meat'],
      'memberDiscountPercent 120 หรือ -5 (ต้อง 0–50)': [
        valid()..['memberDiscountPercent'] = 120,
        valid()..['memberDiscountPercent'] = -5,
      ],
      'stock ติดลบ': [valid()..['stock'] = -1],
    };
    bad.forEach((label, maps) {
      test('ข้อมูลเสีย: $label → FormatException', () {
        for (final m in maps) {
          expect(
            () => Product.fromJson(m),
            throwsFormatException,
            reason:
                'ข้อมูลเสียต้อง throw FormatException ไม่ใช่ TypeError หรือคืนค่ามั่ว: $m',
          );
        }
      });
    });
  });

  group('TODO(2) parseProducts', () {
    test('ข้ามรายการเสีย และเรียก onSkip ครั้งละรายการ', () {
      const text =
          '[{"id":"A1","name":"สะตอ","category":"vegetable","unit":"kg","pricePerUnit":120},'
          '42, {"id":"A2","name":null,"category":"fruit","unit":"kg","pricePerUnit":10},'
          '{"id":"A3","name":"ตะไคร้","category":"herb","unit":"กำ","pricePerUnit":15}]';
      final reasons = <String>[];
      final list = parseProducts(text, onSkip: reasons.add);
      expect(list.map((e) => e.id), ['A1', 'A3']);
      expect(
        reasons,
        hasLength(2),
        reason: 'มีรายการเสีย 2 รายการ (42 และ name null)',
      );
    });
    test('ไม่ส่ง onSkip ก็ต้องทำงานได้ (onSkip เป็น nullable)', () {
      expect(parseProducts('[42]'), isEmpty);
    });
    test('JSON ที่ไม่ใช่ array → FormatException', () {
      expect(() => parseProducts('{"id":"A1"}'), throwsFormatException);
    });
    test('data/products.json: ได้ 27 รายการ ข้าม 3 รายการ', () {
      var skipped = 0;
      final list = parseProducts(
        File('data/products.json').readAsStringSync(),
        onSkip: (_) => skipped++,
      );
      expect(list, hasLength(27));
      expect(skipped, 3);
      expect(list.map((e) => e.id), isNot(contains('P008')));
    });
  });

  group('TODO(3) loadProducts (async)', () {
    test(
      'โหลด data/products.json ได้ 27 รายการ และรายงานรายการเสีย 3 ครั้ง',
      () async {
        final reasons = <String>[];
        final list = await loadProducts(
          'data/products.json',
          onSkip: reasons.add,
        );
        expect(list, hasLength(27));
        expect(reasons, hasLength(3));
      },
    );
    test('ไฟล์ไม่มีอยู่ → Future จบด้วย FileSystemException', () {
      expect(
        loadProducts('data/missing.json'),
        throwsA(isA<FileSystemException>()),
      );
    });
  });

  group('TODO(4) byCategory / sortedByPrice', () {
    final items = [
      p('C', 80),
      p('A', 35, category: 'herb'),
      p('B', 80),
      p('D', 120),
      p('E', 9.5),
    ];
    test('byCategory คืนเฉพาะหมวดที่ขอ', () {
      expect(byCategory(items, 'fruit').map((e) => e.id), ['C', 'B', 'D', 'E']);
      expect(byCategory(items, 'herb').map((e) => e.id), ['A']);
      expect(byCategory(items, 'meat'), isEmpty);
    });
    test(
      'sortedByPrice น้อย→มาก (เปรียบเทียบเป็นตัวเลข) ราคาเท่ากันเรียงตาม id',
      () {
        expect(
          sortedByPrice(items).map((e) => e.id),
          ['E', 'A', 'B', 'C', 'D'],
          reason: '9.5 < 35 < 80 = 80 < 120 (ถ้าได้ 120 ก่อน 35 แปลว่าเรียงแบบข้อความ)',
        );
      },
    );
    test('sortedByPrice(descending: true) มาก→น้อย ราคาเท่ากันยังเรียง id น้อย→มาก', () {
      expect(sortedByPrice(items, descending: true).map((e) => e.id), [
        'D',
        'B',
        'C',
        'A',
        'E',
      ]);
    });
    test('sortedByPrice ต้องไม่แก้ List เดิม', () {
      final before = items.map((e) => e.id).toList();
      sortedByPrice(items);
      expect(
        items.map((e) => e.id),
        before,
        reason: 'ใช้ [...products] หรือ List.of ก่อน sort',
      );
    });
    test('ใช้ร่วมกับ TODO(1)–(3): data/products.json มี fruit 12 รายการ ถูกสุด P012 แพงสุด P001', () async {
      final fruit = sortedByPrice(
        byCategory(await loadProducts('data/products.json'), 'fruit'),
      );
      expect(fruit, hasLength(12));
      expect([fruit.first.id, fruit.last.id], ['P012', 'P001']);
    });
  });

  group('TODO(5) ราคาเป็นสตางค์ (จำนวนเต็ม)', () {
    test('toSatang ปัดเศษ ไม่ตัดทิ้ง (19.99 × 100 ในเลขทศนิยมคือ 1998.9999999999998)', () {
      expect([19.99, 0.29, 1.15, 0.07, 45.5, 150.0].map(toSatang), [
        1999,
        29,
        115,
        7,
        4550,
        15000,
      ], reason: '0.07 × 100 = 7.000000000000001 → ต้องได้ 7 (ห้าม ceil)');
    });
    final longkong = p('P003', 45.5, discount: 3);
    final bean = p('P023', 19.99, discount: 5);
    final banana = p('P026', 39.75, discount: 5);
    test('lineTotalSatang ราคาปกติ: ปัดเป็นสตางค์ (5962.5 → 5963)', () {
      expect(lineTotalSatang(OrderLine(longkong, 2.5)), 11375);
      expect(lineTotalSatang(OrderLine(bean, 3)), 5997);
      expect(lineTotalSatang(OrderLine(banana, 1.5)), 5963);
      expect(
        lineTotalSatang(OrderLine(bean, 0.7)),
        1399,
        reason: '1999 × 0.7 = 1399.3 → 1399 (ห้าม ceil)',
      );
      expect(
        lineTotalSatang(OrderLine(bean, 2.5)),
        4998,
        reason: '1999 × 2.5 = 4997.5 → 4998 (ถ้าได้ 4997 แปลว่าคูณ double ก่อนแปลงเป็นสตางค์)',
      );
    });
    test(
      'lineTotalSatang สมาชิก: ส่วนลดปัดเป็นสตางค์ (ครึ่งปัดขึ้น) แล้วลบออก',
      () {
        expect(
          lineTotalSatang(OrderLine(longkong, 1), member: true),
          4413,
          reason: '4550 × 3% = 136.5 → 137',
        );
        expect(lineTotalSatang(OrderLine(longkong, 2.5), member: true), 11034);
        expect(lineTotalSatang(OrderLine(bean, 3), member: true), 5697);
        expect(lineTotalSatang(OrderLine(banana, 1.5), member: true), 5665);
      },
    );
    test('orderTotalSatang = ผลรวมของแต่ละรายการที่ปัดแล้ว (ไม่ใช่ปัดตอนท้ายครั้งเดียว)', () {
      final order = [
        OrderLine(longkong, 2.5),
        OrderLine(bean, 3),
        OrderLine(banana, 1.5),
      ];
      expect(orderTotalSatang(order), 23335);
      expect(
        orderTotalSatang(order, member: true),
        22396,
        reason: 'ถ้าได้ 22395 แปลว่าคำนวณด้วย double แล้วปัดตอนท้าย (223.95275 → 223.95)',
      );
      expect(formatBaht(orderTotalSatang(order, member: true)), '223.96');
      expect(
        orderTotalSatang([
          OrderLine(longkong, 2.5),
          OrderLine(longkong, 2.5),
        ], member: true),
        22068,
        reason: 'ส่วนลดคิดทีละรายการ (11034 + 11034) ไม่ใช่คิดจากยอดรวม (ได้ 22067)',
      );
    });
    test(
      'ซื้อถั่วฝักยาว 19.99 บาท 10 รายการ รายการละ 1 กำ = 199.90 บาทพอดี',
      () {
        final order = List.generate(10, (_) => OrderLine(bean, 1));
        expect(orderTotalSatang(order), 19990);
        expect(orderTotalSatang([]), 0);
      },
    );
  });
}
