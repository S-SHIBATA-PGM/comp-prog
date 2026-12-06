// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final int N = int.parse(stdin.readLineSync()!);
  const String helloWorld = "Hello World";
  const int one = 1;
  if (N == one) {
    print(helloWorld);
  } else {
    final int A = int.parse(stdin.readLineSync()!);
    final int B = int.parse(stdin.readLineSync()!);
    print(A + B);
  }
  exit(0);
}
