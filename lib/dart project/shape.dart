abstract class Shape {
  late String _color;
  late bool _filled;
  Shape({String color = "red", bool filled = false}) {
    _color = color;
    _filled = filled;
  }
  void setColor(String color) {
    _color = color;
  }
  String getColor() {
    return _color;
  }
  void setFilled(bool filled) {
    _filled = filled;
  }
  bool isFilled() {
    return _filled;
  }
  double getArea();
  double getPerimeter();
  String toString() {
    return "Shape : color: $_color, filled: $_filled ";
  }
}
