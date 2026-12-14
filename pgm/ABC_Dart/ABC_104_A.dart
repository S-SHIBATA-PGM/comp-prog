// import 'dart:collection';
// import 'dart:convert';
import 'dart:io';
// import 'package:intl/intl.dart';
// import 'dart:math';
// import 'dart:typed_data';

class RatingType {
  const RatingType({required this.threshold, required this.contest});

  final int threshold;
  final String contest;
}

void main() {
  final int R = int.parse(stdin.readLineSync()!);
  const String abc = 'ABC';
  const String arc = 'ARC';
  const String agc = 'AGC';
  const int oneThousandTwoHundred = 1200;
  const int twoThousandEightHundred = 2800;
  const List<RatingType> rating = [
    RatingType(threshold: oneThousandTwoHundred, contest: abc),
    RatingType(threshold: twoThousandEightHundred, contest: arc),
  ];
  final String contest =
      rating.where((item) => item.threshold > R).firstOrNull?.contest ?? agc;
  print(contest);
  exit(0);
}
