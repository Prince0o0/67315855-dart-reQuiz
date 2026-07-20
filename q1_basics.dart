const double vatRate = 0.07;

void main() {
  final shopName = 'Dart Cafe';
  print('shopName: $shopName');
  print('vatRate: $vatRate');
  print('-------------');

  List<String> categories = ['Drink', 'Food', 'Dessert'];{
  }

  Map<String, int> menu = {
    'Coffee': 55, 
    'Tea': 50, 
    'Sandwich': 25, 
    'Taco': 40, 
    'Salad': 70
    
    };
  }

    print('ShopCategories: $categories');
    print('TotalMenuItems: ${menu.length}');
    print('Menu : ${menu['Coffee']} Baht');
    print('--------------');

    for (var item in categories) {
      if (menu[item]! >= 50) {
        print('Item: $item, Price: ${menu[item]} Baht');
        print('----------------');
      }
      // print('Item: $item, Price: ${menu[item]} Baht');
    }

    void calcTotal(int price, int qty, double discount) {
      discount = 0;
      final total = price * qty;
      final discountAmount = discount;
      final grandTotal = total - discountAmount;

      print('Total: $total Baht');
      print('Discount: $discountAmount Baht');
      print('Grand Total: $grandTotal Baht');
      print('-----------------');
    }

    calcTotal(55, 2, 0.0);

    String? coupon;
    print('Coupon: ${coupon ?? '0'}');
    print('Coupon: ${coupon ?? 'No coupon'}');
}
  

