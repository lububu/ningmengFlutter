import 'dart:math';

extension doubleEx on double {
  ///角度转弧度
  double get radians => this * (pi / 180);

  ///弧度转角度
  double get degrees => this * (180 / pi);
}
