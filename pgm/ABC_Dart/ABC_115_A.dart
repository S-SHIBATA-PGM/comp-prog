// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

void main() {
  final int D = int.parse(stdin.readLineSync()!);
  const String christmas = 'Christmas';
  const String christmasEve = 'Christmas Eve';
  const String christmasEveEve = 'Christmas Eve Eve';
  const String christmasEveEveEve = 'Christmas Eve Eve Eve';
  const int twentyThird = 23;
  const int twentyFourth = 24;
  const int twentyFifth = 25;
  print(
    D == twentyFifth
        ? christmas
        : D == twentyFourth
        ? christmasEve
        : D == twentyThird
        ? christmasEveEve
        : christmasEveEveEve,
  );
  exit(0);
}
