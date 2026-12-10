// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final int K = int.parse(stdin.readLineSync()!);
  const int two = 2;
  print(K ~/ two * (K ~/ two + K % two));
  exit(0);
}
