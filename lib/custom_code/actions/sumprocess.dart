// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<double> sumprocess(List<dynamic> selectedseats) async {
  double total = 0;
  for (final seat in selectedseats) {
    final fareValue = double.tryParse(seat['fare'].toString()) ?? 0;
    total += fareValue;
  }

  double roundedTax = double.parse(total.roundToDouble().toStringAsFixed(2));

  return roundedTax;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
