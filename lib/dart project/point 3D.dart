
import 'package:untitled/dart%20project/point%202D.dart';


class Point3D extends Point2D {
  double _z = 0;
  Point3D({double x = 0.0, double y = 0.0, double z = 0.0})
      : super(x: x, y: y) {
    _z = z;
  }
  void setXYZ(double x, double y, double z) {
    setXY(x,y);
    _z = z;
  }
  List<double> getXYZ() {
    List<double> xyzList = getXY();
    xyzList.add(_z);
    return xyzList;
  }
  String toString() {
    return "(${getXY()[0]}, ${getXY()[1]}, $_z)";
  }
}