import 'package:untitled/dart%20project/shape.dart';

class Rectangle extends Shape {
  late double _width;
  late double _length;
  Rectangle(
      {double width = 0.0, double length = 0.0, String color = "red", bool filled = false})
      : super(color: color, filled: filled) {
    _width = width;
    _length = length;
  }
  void setWidth(double width) {
    _width = width;
  }
  double getWidth() {
    return _width;
  }
  void setLength(double length) {
    _length = length;
  }
  double getLength() {
    return _length;
  }
  @override
  double getArea() {
    return _width * _length;
  }
  @override
  double getPerimeter() {
    return 2 * (_width + _length);
  }
  String toString() {
    return "Rectangle : width: $_width, length: $_length, color: ${getColor()}, filled: ${isFilled()}";
  }
}