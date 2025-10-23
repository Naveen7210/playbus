// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<double> discountprocess(double sum, double discount) async {
  if (sum <= 0 || discount <= 0) return 0;
  double discountsum = 0;
  discountsum = sum * (discount / 100);

  double roundedTax =
      double.parse(discountsum.roundToDouble().toStringAsFixed(2));

  return roundedTax;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
