// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<double> overallsum(double sum, double discount, double tax) async {
  if (sum <= 0 || tax <= 0) return 0;
  double overallsum = 0;
  overallsum = sum - discount + tax;

  double roundedTax =
      double.parse(overallsum.roundToDouble().toStringAsFixed(2));

  return roundedTax;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
