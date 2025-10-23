// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<dynamic>> selectseatprocess(
    String fare,
    String seatstatus,
    String gender,
    String seatno,
    String seatcode,
    List<dynamic> selectedseats) async {
  final newSeat = {
    'fare': fare,
    'seatstatus': seatstatus,
    'gender': gender,
    'seatno': seatno,
    'seatcode': seatcode,
  };
  final updatedSeats = List<dynamic>.from(selectedseats);
  final existingIndex = updatedSeats.indexWhere(
    (seat) => seat['seatno'] == seatno,
  );
  if (existingIndex != -1) {
    updatedSeats.removeAt(existingIndex);
  } else {
    updatedSeats.add(newSeat);
  }
  return updatedSeats;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
