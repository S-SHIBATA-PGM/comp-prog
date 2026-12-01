// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final [double T, double X] = stdin
      .readLineSync()!
      .split(' ')
      .map(double.parse)
      .toList();
  const int ten = 10;
  print((T / X).toStringAsFixed(ten));
  exit(0);
}
