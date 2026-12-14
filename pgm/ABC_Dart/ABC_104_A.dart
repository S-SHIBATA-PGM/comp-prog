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
  const String ABC = 'ABC';
  const String ARC = 'ARC';
  const String AGC = 'AGC';
  const int oneThousandTwoHundred = 1200;
  const int twoThousandEightHundred = 2800;
  const List<RatingType> rating = [
    RatingType(threshold: oneThousandTwoHundred, contest: ABC),
    RatingType(threshold: twoThousandEightHundred, contest: ARC),
  ];
  final String contest =
      rating.where((item) => item.threshold > R).firstOrNull?.contest ?? AGC;
  print(contest);
  exit(0);
}
