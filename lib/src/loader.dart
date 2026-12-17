import 'dart:convert';
import 'dart:io';

import 'product.dart';

/// แปลงข้อความ JSON (ต้องเป็น array) เป็นรายการ Product
/// รายการที่ผิดรูปแบบให้ "ข้าม" และเรียก onSkip(เหตุผล) หนึ่งครั้งต่อรายการ
List<Product> parseProducts(
  String jsonText, {
  void Function(String reason)? onSkip,
}) {
  final decoded = jsonDecode(jsonText);
  if (decoded is! List) {
    throw const FormatException('ข้อมูล JSON ต้องเป็น List');
  }

  final products = <Product>[];
  for (var i = 0; i < decoded.length; i++) {
    final item = decoded[i];
    if (item is! Map<String, dynamic>) {
      onSkip?.call('รายการที่ ${i + 1}: ไม่ใช่ Object (Map)');
      continue;
    }
    try {
      products.add(Product.fromJson(item));
    } on FormatException catch (e) {
      onSkip?.call('รายการที่ ${i + 1}: ${e.message}');
    }
  }
  return products;
}

/// อ่านไฟล์แบบ asynchronous แล้วแปลงด้วย parseProducts
Future<List<Product>> loadProducts(
  String path, {
  void Function(String reason)? onSkip,
}) async {
  final text = await File(path).readAsString();
  return parseProducts(text, onSkip: onSkip);
}
