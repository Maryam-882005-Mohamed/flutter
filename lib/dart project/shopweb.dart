import 'ShopingCart.dart';
import 'product.dart';
import 'visitor.dart';

class ShopWebSite {
  List<Product> products = [];
  List<Visitor> visitors = [];

  void addVisitor(String name, String email) {
    Visitor visitor = Visitor();
    visitor.name = name;
    visitor.email = email;
    visitor.shopingcart = ShopingCart();
    visitors.add(visitor);
  }

  void addProduct(Product product) {
    products.add(product);
  }

  void removeProduct(String name) {
    products.removeWhere((p) => p.name == name);
  }

  int? searchProductByName(String name) {
    for (var p in products) {
      if (p.name == name) {
        return products.indexOf(p);
      }
    }
    return null;
  }

  int? searchProductByPrice(double price) {
    int index = 0;
    for (var p in products) {
      if (p.price == price) {
        index = products.indexOf(p);
      }
    }
    return index;
  }

  void showProducts() {
    products.forEach((p) {
      print('Product : ${p.name}');
    });
  }
}
