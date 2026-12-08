// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
import 'dart:typed_data';

void main() {
  final [int A, int B, int C] = stdin
      .readLineSync()!
      .split(' ')
      .map(int.parse)
      .toList();
  const int one = 1;
  const int two = 2;
  const int ten = 10;
  const int zero = 0;
  final Int32List abc = Int32List.fromList([A, B, C])
    ..sort((x, y) => y.compareTo(x));
  print(ten * abc[zero] + abc[one] + abc[two]);
  exit(0);
}
