const double vatRate = 0.7 ;

double calcTotal({required int price , required int qty, double discount = 0}){
  double subtotal = (price * qty).toDouble();
  double afterDiscount = subtotal - discount;
  double total = afterDiscount * (1 + vatRate);
  return total;
}

void main(){
  String shopName = "Dart cafe";
  print("Welcome to $shopName");

  List<String> catagories = ["เครื่องดื่ม", "ขนมหวาน", "อาหารจานเดียว"];

  Map<String, double> menu = {
  "ชาเย็น": 30.0,
  "กาแฟเย็น": 35.0,
  "เค้กช็อกโกแลต": 55.0,
  "ข้าวผัด": 55.0,

  };
  print("เมนูของร้าน: $catagories");
  print("อัตราภาษี: $vatRate");
  print("-----");
  print("จำนวนเมนูทั้งหมด: ${menu.length}");
  print("เมนูที่มีราคามากกว่า 50 บาท");
  for (var entry in menu.entries){
    if (entry.value > 50) {
      print("${entry.key}: ${entry.value}");
    } 
  } 
    print("------");

    double totalNoDiscount = calcTotal(price: 55, qty: 2);
  double totalWithDiscount = calcTotal(price: 55, qty: 2, discount: 10);
  print('ยอดสุทธิ(ไม่มีส่วนลด): $totalNoDiscount บาท');
  print('ยอดสุทธิ(ส่วนลด 10 บาท): $totalWithDiscount บาท');
  print('------');
  
String? coupon; 
  print('ความยาวคูปอง: ${coupon?.length ?? 0}');
  coupon ??= 'NO-COUPON';
  print('คูปองหลังกำหนดค่า: $coupon');
}
  

