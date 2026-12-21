// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final int A = int.parse(stdin.readLineSync()!);
  const String abc = "ABC";
  const String abd = "ABD";
  const int thousand = 1000;
  print(A < thousand ? abc : abd);
  exit(0);
}
