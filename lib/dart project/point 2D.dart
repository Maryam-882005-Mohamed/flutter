class Point2D {
  double _x = 0;
  double _y = 0;
  Point2D({double x=0.0, double y=0.0}) {
    _x = x;
    _y = y;
  }
  void setXY(double x, double y) {
    _x = x;
    _y = y;
  }
  List<double> getXY() {
    return [_x, _y];
  }
  String toString() {
    return "($_x, $_y)";
  }
}
