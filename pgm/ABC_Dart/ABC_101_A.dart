// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final String S = stdin.readLineSync()!;
  const String blank = '';
  const String plus = '+';
  const int one = 1;
  const int zero = 0;
  print(
    S
        .split(blank)
        .fold<int>(zero, (int acc, String c) => acc + (c == plus ? one : -one)),
  );
  exit(0);
}
