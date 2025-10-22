class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);

  Point translate(int dx, int dy) {
    return Point(this.x + dx, this.y + dy);
  }

  @override
  String toString() {
    return '($x,$y)';
  }
}
