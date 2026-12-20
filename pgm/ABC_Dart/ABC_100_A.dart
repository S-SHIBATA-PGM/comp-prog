// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final [int A, int B] = stdin
      .readLineSync()!
      .split(' ')
      .map(int.parse)
      .toList();
  const String yay = "Yay!";
  const String no = ":(";
  const int eight = 8;
  print(A <= eight && B <= eight ? yay : no);
  exit(0);
}
