void main() {
  print('--- แบบฝึก 1 ---');
  final item = 'มังคุด';
  final kg = 3;
  final pricePerKg = 85.50;
  print('$item $kg กก. รวม ${(kg * pricePerKg).toStringAsFixed(2)} บาท');

  print('--- แบบฝึก 2 ---');
  final totalKg = 25;
  final boxKg = 4;
  print('ได้ ${totalKg ~/ boxKg} กล่อง เหลือ ${totalKg % boxKg} กก.');

  print('--- แบบฝึก 3 ---');
  print(noteText(null));
  print(noteText('  ส่งก่อนเที่ยง  '));
  final stock = {'มังคุด': 40, 'ทุเรียน': 15};
  print(stockOf(stock, 'มังคุด'));
  print(stockOf(stock, 'ลองกอง'));

  print('--- แบบฝึก 4 ---');
  final prices = [120, 45, 80, 35, 150];
  final total = prices.fold<int>(0, (sum, p) => sum + p);
  final sortedPrices = [...prices]..sort();
  final maxPrice = sortedPrices.last;
  print('รวม $total บาท');
  print('แพงสุด $maxPrice บาท');
  print('เรียง $sortedPrices');
  print('เดิม $prices');

  print('--- แบบฝึก 5 ---');
  final provinces = ['ตรัง', 'สงขลา', 'ตรัง', 'นครศรีธรรมราช', 'สงขลา', 'ตรัง'];
  final count = <String, int>{};
  for (final p in provinces) {
    count[p] = (count[p] ?? 0) + 1;
  }
  print(count);
  print('ตรัง: ${count['ตรัง']}');

  print('--- แบบฝึก 6 ---');
  final shopA = {'มังคุด', 'สะตอ', 'เงาะ'};
  final shopB = {'มังคุด', 'สะตอ', 'ลองกอง'};
  print(shopA.intersection(shopB));
  print(shopA.union(shopB).length);
  print(shopA.contains('ลองกอง'));

  print('--- แบบฝึก 7 ---');
  print(priceFor(2, 60).toStringAsFixed(2));
  print(priceFor(2, 60, discountPercent: 10).toStringAsFixed(2));
  print(priceFor(2, 62.5, discountPercent: 20).toStringAsFixed(2));

  print('--- แบบฝึก 8 ---');
  final memberPrice = makeDiscounter(5);
  final rawPrices = [120.0, 45.0, 80.0, 200.0];
  final discounted = rawPrices
      .where((p) => p >= 80)
      .map((p) => memberPrice(p).toStringAsFixed(2))
      .toList();
  print(discounted);
}

// TODO(3a)
String noteText(String? note) {
  return note?.trim() ?? 'ไม่มีหมายเหตุ';
}

// TODO(3b)
int stockOf(Map<String, int> stock, String name) {
  return stock[name] ?? 0;
}

// TODO(7)
double priceFor(double kg, double pricePerKg, {int discountPercent = 0}) {
  return kg * pricePerKg * (100 - discountPercent) / 100;
}

// TODO(8a)
double Function(double) makeDiscounter(int percent) {
  return (double price) => price * (100 - percent) / 100;
}
