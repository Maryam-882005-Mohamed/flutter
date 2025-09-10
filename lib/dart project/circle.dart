import 'package:untitled/dart%20project/shape.dart';

class Circle extends Shape{
  late double radius;
  Circle({double radius = 0.0, String color = "red", bool filled = false})
      : super(color: color, filled: filled) {
    radius = radius;
  }
  void setRadius(double radius) {
    radius = radius;
  }
  double getRadius() {
    return radius;
  }
  @override
  double getArea() {
    return 3.14 * radius * radius;
  }
  @override
  double getPerimeter() {
    return 2 * 3.14 * radius;
  }
  String toString() {
    return "Circle : radius: $radius, color: ${getColor()}, filled: ${isFilled()} ";
  }
}