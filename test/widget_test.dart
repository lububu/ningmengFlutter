// This is a basic Flutter widgets test.
//
// To perform an interaction with a widgets in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widgets
// tree, read text, and verify that the values of widgets properties are correct.

import 'dart:math';

import 'package:intl/intl.dart';
import 'package:mika/core/extends/date_time.dart';

class Student {
  var name = "";

  int age = 0;

  Student() {
    name = "aweg";
    age = 1111;
  }

  Student.normal(this.name, this.age) {
    print('$name  $age');
  }
}

void main() async {
  int aa =1756110163028 ;
 final date =  DateTime.fromMillisecondsSinceEpoch(aa);

 print(date.formatDateTime());
}
