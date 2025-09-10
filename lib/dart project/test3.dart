import 'dart:math';
import 'REctangle.dart';
import 'circle.dart';

main(){
  Circle c1 = Circle(radius: 10, color: "green", filled: true);
  print(c1.toString());
  print("Area: ${c1.getArea()}");
  print("Perimeter: ${c1.getPerimeter()}");
  Rectangle r1 = Rectangle(width: 9, length: 2, color: "yellow", filled: false);
  print(r1.toString());
  print("Area: ${r1.getArea()}");
  print("Perimeter: ${r1.getPerimeter()}");
}