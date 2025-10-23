import 'package:flutter/material.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  List<dynamic> _selectedseats = [jsonDecode('{}')];
  List<dynamic> get selectedseats => _selectedseats;
  set selectedseats(List<dynamic> value) {
    _selectedseats = value;
  }

  void addToSelectedseats(dynamic value) {
    selectedseats.add(value);
  }

  void removeFromSelectedseats(dynamic value) {
    selectedseats.remove(value);
  }

  void removeAtIndexFromSelectedseats(int index) {
    selectedseats.removeAt(index);
  }

  void updateSelectedseatsAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    selectedseats[index] = updateFn(_selectedseats[index]);
  }

  void insertAtIndexInSelectedseats(int index, dynamic value) {
    selectedseats.insert(index, value);
  }

  String _pickupcode = '';
  String get pickupcode => _pickupcode;
  set pickupcode(String value) {
    _pickupcode = value;
  }

  String _dropincode = '';
  String get dropincode => _dropincode;
  set dropincode(String value) {
    _dropincode = value;
  }

  String _pickupname = '';
  String get pickupname => _pickupname;
  set pickupname(String value) {
    _pickupname = value;
  }

  String _pickupaddress = '';
  String get pickupaddress => _pickupaddress;
  set pickupaddress(String value) {
    _pickupaddress = value;
  }

  String _dropupname = '';
  String get dropupname => _dropupname;
  set dropupname(String value) {
    _dropupname = value;
  }

  String _dropupaddress = '';
  String get dropupaddress => _dropupaddress;
  set dropupaddress(String value) {
    _dropupaddress = value;
  }

  String _pickuptime = '';
  String get pickuptime => _pickuptime;
  set pickuptime(String value) {
    _pickuptime = value;
  }

  String _dropuptime = '';
  String get dropuptime => _dropuptime;
  set dropuptime(String value) {
    _dropuptime = value;
  }

  double _seatsum = 0.0;
  double get seatsum => _seatsum;
  set seatsum(double value) {
    _seatsum = value;
  }

  double _taxsum = 0.0;
  double get taxsum => _taxsum;
  set taxsum(double value) {
    _taxsum = value;
  }

  double _discountsum = 0.0;
  double get discountsum => _discountsum;
  set discountsum(double value) {
    _discountsum = value;
  }

  double _overallsum = 0.0;
  double get overallsum => _overallsum;
  set overallsum(double value) {
    _overallsum = value;
  }
}
