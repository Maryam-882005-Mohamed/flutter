import 'product.dart';

class ShopingCart {
  List<Product> products = [];

  void addProduct(Product product) {
    products.add(product);
  }

  void removeProduct(String productName) {
    for (int i = 0; i < products.length; i++) {
      if (products[i].name == productName) {
        products.removeAt(i);
        break;
      }
    }
  }

  double totalPrice() {
    double total = 0;
    products.forEach((element) {
      total += element.price;
    });
    return total;
  }

  double totalAfterDiscount() {
    double total = 0;
    products.forEach((element) {
      total = element.price - (element.price / 100 * element.discount);
    });
    return total;
  }
}
