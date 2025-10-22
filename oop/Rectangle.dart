import 'Point.dart';

class Rectangle {
  Point bottomRight;
  Point topLeft;
  Rectangle(this.bottomRight, this.topLeft);
  
  get width => (bottomRight.x - topLeft.x).abs();

  get heght => (topLeft.y - bottomRight.y).abs();
  
  get area => heght() * width();
}