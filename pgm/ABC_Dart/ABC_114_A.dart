// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
import 'dart:typed_data';

void main() {
  final int X = int.parse(stdin.readLineSync()!);
  const String YES = 'YES';
  const String NO = 'NO';
  const int three = 3;
  const int five = 5;
  const int seven = 7;
  final Int32List shichigosan = Int32List.fromList([seven, five, three]);
  print(shichigosan.contains(X) ? YES : NO);
  exit(0);
}
