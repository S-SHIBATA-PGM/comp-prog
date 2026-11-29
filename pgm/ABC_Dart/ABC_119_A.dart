// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final String S = stdin.readLineSync()!;
  const String boundaryDate = "2019/04/30";
  const String heisei = "Heisei";
  const String tbd = "TBD";
  const int zero = 0;
  print(S.compareTo(boundaryDate) <= zero ? heisei : tbd);
  exit(0);
}
