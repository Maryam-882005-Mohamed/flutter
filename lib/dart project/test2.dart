import 'package:untitled/dart%20project/point%202D.dart';
import 'package:untitled/dart%20project/point%203D.dart';


void main() {

  Point2D p2 = Point2D();
  p2.setXY(10.45, 12.89);
  print("Point2D for getter XY: ${p2.getXY()}");
  print("Point2D for to string function : ${p2}");
  print("-------------------------------------------------");
  Point3D p3= Point3D();
  p3.setXYZ(10.45, 12.89, 9.8);
  print("Point3D for getter XYZ: ${p3.getXYZ()}");
  print("Point3D for to string : ${p3}");
}