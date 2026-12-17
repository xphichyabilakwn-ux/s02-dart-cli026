import 'product.dart';

// สำหรับมือใหม่: ไฟล์นี้กรอง/เรียงสินค้า (TODO 4) และคิดเงินเป็น "สตางค์" แบบ int (TODO 5)
//   - ทำไมสตางค์: double เก็บ 19.99 ได้แค่ "ประมาณ" (19.99 * 100 = 1998.999...) จึงคิดเป็นจำนวนเต็ม
//     แล้วค่อยแปลงเป็นบาทด้วย formatBaht ตอนแสดงผล
//
/// สินค้าเฉพาะหมวด category (คืน List ใหม่)
List<Product> byCategory(List<Product> products, String category) {
  // TODO(4a): ใช้ where(...).toList()
  // มือใหม่: where คืน Iterable (ยังไม่ใช่ List) ต้องปิดท้ายด้วย .toList()
  throw UnimplementedError('TODO(4a) byCategory');
}

/// เรียงตาม pricePerUnit (น้อย→มาก หรือ มาก→น้อยถ้า descending)
/// ราคาเท่ากันให้เรียงตาม id (น้อย→มาก) และห้ามแก้ List เดิม
List<Product> sortedByPrice(List<Product> products, {bool descending = false}) {
  // TODO(4b): คัดลอก List ก่อน ([...products]) แล้ว sort ด้วย compareTo
  // มือใหม่: compareTo คืนลบ/0/บวก · a.compareTo(b) = น้อย→มาก · b.compareTo(a) = มาก→น้อย
  // ถ้าราคาเท่ากัน (ได้ 0) ให้เทียบ id ต่อ
  throw UnimplementedError('TODO(4b) sortedByPrice');
}

/// รายการในคำสั่งซื้อ: สินค้า + ปริมาณ (kg ใช้ทศนิยมได้ เช่น 1.5)
// OrderLine = 1 บรรทัดในใบสั่งซื้อ: สินค้า + ปริมาณ (num = int หรือ double ก็ได้ เช่น 3 กำ หรือ 2.5 kg)
class OrderLine {
  final Product product;
  final num quantity;
  const OrderLine(this.product, this.quantity);
}

/// บาท → สตางค์ (จำนวนเต็ม) เช่น 19.99 → 1999
int toSatang(double baht) {
  // TODO(5a): บรรทัดนี้ "ตัดเศษทิ้ง" ทำให้ 19.99 กลายเป็น 1998 สตางค์ — แก้ให้ถูก
  // มือใหม่: toInt() ตัดเศษทิ้ง · round() ปัดไปค่าที่ใกล้ที่สุด
  return (baht * 100).toInt();
}

/// ราคารวมของ 1 รายการ เป็นสตางค์ (ดูขั้นตอนในใบงาน)
int lineTotalSatang(OrderLine line, {bool member = false}) {
  // TODO(5b): subtotal = ปัด(สตางค์ของราคา × quantity)
  //   ถ้า member: ส่วนลด = ปัดครึ่งขึ้น(subtotal × memberDiscountPercent ÷ 100) แล้ว subtotal − ส่วนลด
  // มือใหม่: ทำเป็น int ทุกขั้น ปัดเป็นสตางค์ทีละรายการก่อน แล้วค่อยรวม (ตัวอย่างตัวเลขอยู่ในใบงาน)
  throw UnimplementedError('TODO(5b) lineTotalSatang');
}

/// ราคารวมทั้งคำสั่งซื้อ เป็นสตางค์ = ผลรวมของ lineTotalSatang ทุกรายการ
int orderTotalSatang(List<OrderLine> lines, {bool member = false}) {
  // TODO(5c): รวม lineTotalSatang ของทุกรายการ (ใช้ fold หรือ for)
  throw UnimplementedError('TODO(5c) orderTotalSatang');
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
