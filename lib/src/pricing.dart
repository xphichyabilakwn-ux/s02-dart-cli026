import 'product.dart';

/// สินค้าเฉพาะหมวด category (คืน List ใหม่)
List<Product> byCategory(List<Product> products, String category) {
  return products.where((p) => p.category == category).toList();
}

/// เรียงตาม pricePerUnit (น้อย→มาก หรือ มาก→น้อยถ้า descending)
/// ราคาเท่ากันให้เรียงตาม id (น้อย→มาก) และห้ามแก้ List เดิม
List<Product> sortedByPrice(List<Product> products, {bool descending = false}) {
  final copy = [...products];
  copy.sort((a, b) {
    final cmp = descending
        ? b.pricePerUnit.compareTo(a.pricePerUnit)
        : a.pricePerUnit.compareTo(b.pricePerUnit);
    if (cmp != 0) return cmp;
    return a.id.compareTo(b.id);
  });
  return copy;
}

/// รายการในคำสั่งซื้อ: สินค้า + ปริมาณ (kg ใช้ทศนิยมได้ เช่น 1.5)
class OrderLine {
  final Product product;
  final num quantity;
  const OrderLine(this.product, this.quantity);
}

/// บาท → สตางค์ (จำนวนเต็ม) เช่น 19.99 → 1999
int toSatang(double baht) {
  return (baht * 100).round();
}

/// ราคารวมของ 1 รายการ เป็นสตางค์ (ดูขั้นตอนในใบงาน)
int lineTotalSatang(OrderLine line, {bool member = false}) {
  final unitSatang = toSatang(line.product.pricePerUnit);
  final subtotal = (unitSatang * line.quantity).round();
  if (!member || line.product.memberDiscountPercent == 0) {
    return subtotal;
  }
  // ปัดครึ่งขึ้น (half-up) ด้วยจำนวนเต็ม: (subtotal * percent + 50) ~/ 100
  final discount = (subtotal * line.product.memberDiscountPercent + 50) ~/ 100;
  return subtotal - discount;
}

/// ราคารวมทั้งคำสั่งซื้อ เป็นสตางค์ = ผลรวมของ lineTotalSatang ทุกรายการ
int orderTotalSatang(List<OrderLine> lines, {bool member = false}) {
  return lines.fold(
    0,
    (sum, line) => sum + lineTotalSatang(line, member: member),
  );
}

/// สตางค์ → ข้อความบาท เช่น 123456 → "1,234.56" (ให้มาแล้ว ไม่ต้องแก้)
String formatBaht(int satang) {
  final sign = satang < 0 ? '-' : '';
  final abs = satang.abs();
  final baht = (abs ~/ 100).toString();
  final buf = StringBuffer();
  for (var i = 0; i < baht.length; i++) {
    if (i > 0 && (baht.length - i) % 3 == 0) buf.write(',');
    buf.write(baht[i]);
  }
  return '$sign$buf.${(abs % 100).toString().padLeft(2, '0')}';
}
