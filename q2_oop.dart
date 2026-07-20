abstract class MenuItem{
  final String name ;
  final double basePrice;

  static int itemCount = 0;

  MenuItem({required this.name, required this.basePrice});
  double price();

  void show() {
    print('$name - ${price()} บาท');
  }
}
class Drink extends MenuItem{
  final int toppings;

  Drink({required String name, required double basePrice, required this.toppings})
      : super(name: name, basePrice: basePrice);

  @override
  double price() {
    return basePrice + (10 * toppings);
  }
}
class Food extends MenuItem{
  final String size;

  Food({required String name, required double basePrice, required this.size})
      : super(name: name, basePrice: basePrice);

  @override
  double price() {
    double multiplier;
    switch (size) {
      case 'S':
        multiplier = 1.0;
        break;
      case 'M':
        multiplier = 1.2;
        break;
      case 'L':
        multiplier = 1.5;
        break;
      default:
        multiplier = 1.0;
    }
    return basePrice * multiplier;
  }



}


class Wallet{

double _balance = 0;

Wallet(double initialBalance) {
  _balance = initialBalance;
}

double get balance => _balance ;

  set balance(double value) {
    if (value < 0) {
      print('ผิดพลาด: ยอดเงินติดลบไม่ได้');
      return;
    }
    _balance = value;
  }

  bool pay(double amount) {
    if (_balance >= amount) {
      _balance -= amount;
      return true;
    } else {
      print('ยอดเงินไม่พอ');
      return false;
    }
  }

}

enum OrderStatus { pending, paid, cancelled }

String statusText(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return 'รอชำระเงิน';
    case OrderStatus.paid:
      return 'ชำระเงินแล้ว';
    case OrderStatus.cancelled:
      return 'ยกเลิกคำสั่งซื้อ';
  }


}


void main() {
  List<MenuItem> order = [
    Drink(name: 'ลาเต้', basePrice: 55, toppings: 1),
    Food(name: 'ข้าวผัด', basePrice: 60, size: 'L'),
    Drink(name: 'อเมริกาโน่', basePrice: 45, toppings: 0),
  ];

  double total = 0;
  for (var item in order) {
    item.show();
    total += item.price();
  }
  print('ยอดรวมทั้งสิ้น: $total บาท');
  print('---');

  Wallet wallet = Wallet(300);

  wallet.balance = -50;

  OrderStatus status1 = OrderStatus.pending;

  bool success1 = wallet.pay(200); 
  if (success1) {
    status1 = OrderStatus.paid;
    print('ชำระเงินสำเร็จ');
  }
  print('สถานะ: ${statusText(status1)}');
  print('ยอดคงเหลือ: ${wallet.balance} บาท');

  bool success2 = wallet.pay(500);
  OrderStatus status2 = success2 ? OrderStatus.paid : OrderStatus.pending;
  print('สถานะ: ${statusText(status2)}');
  print('ยอดคงเหลือ: ${wallet.balance} บาท');
  print('---');

  print('จำนวนรายการเมนูที่ถูกสร้าง: ${MenuItem.itemCount}');
}