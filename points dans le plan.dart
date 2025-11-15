class Point {
  double x, y;
  Point(this.x, this.y);
  void move(double dx, double dy) {
    x += dx;
    y += dy;
  }
  void display() {
    print('Point: ($x, $y)');
  }
}