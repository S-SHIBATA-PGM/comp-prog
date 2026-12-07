// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final String N = stdin.readLineSync()!;
  const String blank = '';
  const String sOne = '1';
  const String sNine = '9';
  print(N.split(blank).map((s) => s == sOne ? sNine : sOne).join(blank));
  exit(0);
}
