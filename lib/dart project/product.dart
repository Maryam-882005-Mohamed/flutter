import 'dart:core';

class Product {
  late String name;
  late String description;
  late double price;
  late double discount;
  late int quantity;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.quantity,
  });
}
