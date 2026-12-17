/// หมวดสินค้าที่รองรับ และหน่วยขายที่รองรับ
const validCategories = {'fruit', 'vegetable', 'herb'};
const validUnits = {'kg', 'กำ', 'ลูก'};

class Product {
  final String id;
  final String name;
  final String category;
  final String unit;
  final double pricePerUnit;
  final int stock;
  final String farmerProvince;
  final int memberDiscountPercent;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.pricePerUnit,
    this.stock = 0,
    this.farmerProvince = 'ไม่ระบุ',
    this.memberDiscountPercent = 0,
  });

  /// สร้าง Product จาก Map ที่ได้จาก jsonDecode
  /// ข้อมูลผิดรูปแบบ → throw FormatException (ดูกติกาในใบงาน)
  factory Product.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final category = json['category'];
    final unit = json['unit'];
    final price = json['pricePerUnit'];
    final stock = json['stock'] ?? 0;
    final province = json['farmerProvince'] ?? 'ไม่ระบุ';
    final discount = json['memberDiscountPercent'] ?? 0;

    if (id is! String || id.isEmpty) {
      throw FormatException('id ต้องเป็นข้อความที่ไม่ว่าง', id);
    }
    if (name is! String || name.trim().isEmpty) {
      throw FormatException('name ต้องเป็นข้อความที่ไม่ว่าง ($id)', name);
    }
    if (category is! String || !validCategories.contains(category)) {
      throw FormatException('category ไม่ถูกต้อง ($id)', category);
    }
    if (unit is! String || !validUnits.contains(unit)) {
      throw FormatException('unit ไม่ถูกต้อง ($id)', unit);
    }
    if (price is! num || price <= 0) {
      throw FormatException(
        'pricePerUnit ต้องเป็นตัวเลขที่มากกว่า 0 ($id)',
        price,
      );
    }
    if (stock is! int || stock < 0) {
      throw FormatException(
        'stock ต้องเป็นจำนวนเต็มตั้งแต่ 0 ขึ้นไป ($id)',
        stock,
      );
    }
    if (province is! String) {
      throw FormatException('farmerProvince ต้องเป็นข้อความ ($id)', province);
    }
    if (discount is! int || discount < 0 || discount > 50) {
      throw FormatException(
        'memberDiscountPercent ต้องเป็นจำนวนเต็ม 0-50 ($id)',
        discount,
      );
    }

    return Product(
      id: id,
      name: name.trim(),
      category: category,
      unit: unit,
      pricePerUnit: price.toDouble(),
      stock: stock,
      farmerProvince: province,
      memberDiscountPercent: discount,
    );
  }

  @override
  String toString() => '$id $name ${pricePerUnit.toStringAsFixed(2)} บาท/$unit';
}
