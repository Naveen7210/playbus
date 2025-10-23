import '/flutter_flow/flutter_flow_util.dart';
import 'buseats_widget.dart' show BuseatsWidget;
import 'package:flutter/material.dart';

class BuseatsModel extends FlutterFlowModel<BuseatsWidget> {
  ///  Local state fields for this component.

  double? seatfaregrp = 0.0;

  bool seatfarestatus = false;

  List<dynamic> lowerseat1 = [];
  void addToLowerseat1(dynamic item) => lowerseat1.add(item);
  void removeFromLowerseat1(dynamic item) => lowerseat1.remove(item);
  void removeAtIndexFromLowerseat1(int index) => lowerseat1.removeAt(index);
  void insertAtIndexInLowerseat1(int index, dynamic item) =>
      lowerseat1.insert(index, item);
  void updateLowerseat1AtIndex(int index, Function(dynamic) updateFn) =>
      lowerseat1[index] = updateFn(lowerseat1[index]);

  List<dynamic> lowerseat2 = [];
  void addToLowerseat2(dynamic item) => lowerseat2.add(item);
  void removeFromLowerseat2(dynamic item) => lowerseat2.remove(item);
  void removeAtIndexFromLowerseat2(int index) => lowerseat2.removeAt(index);
  void insertAtIndexInLowerseat2(int index, dynamic item) =>
      lowerseat2.insert(index, item);
  void updateLowerseat2AtIndex(int index, Function(dynamic) updateFn) =>
      lowerseat2[index] = updateFn(lowerseat2[index]);

  List<dynamic> lowerseat3 = [];
  void addToLowerseat3(dynamic item) => lowerseat3.add(item);
  void removeFromLowerseat3(dynamic item) => lowerseat3.remove(item);
  void removeAtIndexFromLowerseat3(int index) => lowerseat3.removeAt(index);
  void insertAtIndexInLowerseat3(int index, dynamic item) =>
      lowerseat3.insert(index, item);
  void updateLowerseat3AtIndex(int index, Function(dynamic) updateFn) =>
      lowerseat3[index] = updateFn(lowerseat3[index]);

  List<dynamic> lowerseat4 = [];
  void addToLowerseat4(dynamic item) => lowerseat4.add(item);
  void removeFromLowerseat4(dynamic item) => lowerseat4.remove(item);
  void removeAtIndexFromLowerseat4(int index) => lowerseat4.removeAt(index);
  void insertAtIndexInLowerseat4(int index, dynamic item) =>
      lowerseat4.insert(index, item);
  void updateLowerseat4AtIndex(int index, Function(dynamic) updateFn) =>
      lowerseat4[index] = updateFn(lowerseat4[index]);

  List<dynamic> selectedseats = [];
  void addToSelectedseats(dynamic item) => selectedseats.add(item);
  void removeFromSelectedseats(dynamic item) => selectedseats.remove(item);
  void removeAtIndexFromSelectedseats(int index) =>
      selectedseats.removeAt(index);
  void insertAtIndexInSelectedseats(int index, dynamic item) =>
      selectedseats.insert(index, item);
  void updateSelectedseatsAtIndex(int index, Function(dynamic) updateFn) =>
      selectedseats[index] = updateFn(selectedseats[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - lowerseatgrp] action in Container widget.
  List<dynamic>? griditem;
  // Stores action output result for [Custom Action - lowerseatgrp] action in Text widget.
  List<dynamic>? griditems2;
  // Stores action output result for [Custom Action - lowerseatgrp] action in Text widget.
  List<dynamic>? griditems;
  // Stores action output result for [Custom Action - selectseatprocess] action in Container widget.
  List<dynamic>? updatedseats;
  // Stores action output result for [Custom Action - sumprocess] action in Container widget.
  double? sum40;
  // Stores action output result for [Custom Action - discountprocess] action in Container widget.
  double? dicount40;
  // Stores action output result for [Custom Action - taxprocess] action in Container widget.
  double? taxsum40;
  // Stores action output result for [Custom Action - overallsum] action in Container widget.
  double? overallsum10;
  // Stores action output result for [Custom Action - selectseatprocess] action in Text widget.
  List<dynamic>? updatedselseats;
  // Stores action output result for [Custom Action - sumprocess] action in Text widget.
  double? sum4;
  // Stores action output result for [Custom Action - discountprocess] action in Text widget.
  double? dicount4;
  // Stores action output result for [Custom Action - taxprocess] action in Text widget.
  double? taxsum4;
  // Stores action output result for [Custom Action - overallsum] action in Text widget.
  double? overallsum1;
  // Stores action output result for [Custom Action - selectseatprocess] action in Container widget.
  List<dynamic>? updatedselseat30;
  // Stores action output result for [Custom Action - sumprocess] action in Container widget.
  double? sum30;
  // Stores action output result for [Custom Action - discountprocess] action in Container widget.
  double? dicount30;
  // Stores action output result for [Custom Action - taxprocess] action in Container widget.
  double? overallsum20;
  // Stores action output result for [Custom Action - selectseatprocess] action in Text widget.
  List<dynamic>? updatedselseat3;
  // Stores action output result for [Custom Action - sumprocess] action in Text widget.
  double? sum3;
  // Stores action output result for [Custom Action - discountprocess] action in Text widget.
  double? dicount3;
  // Stores action output result for [Custom Action - taxprocess] action in Text widget.
  double? taxsum3;
  // Stores action output result for [Custom Action - overallsum] action in Text widget.
  double? overallsum2;
  // Stores action output result for [Custom Action - selectseatprocess] action in Container widget.
  List<dynamic>? updatedselseat20;
  // Stores action output result for [Custom Action - sumprocess] action in Container widget.
  double? sum20;
  // Stores action output result for [Custom Action - discountprocess] action in Container widget.
  double? dicount20;
  // Stores action output result for [Custom Action - taxprocess] action in Container widget.
  double? taxsum20;
  // Stores action output result for [Custom Action - overallsum] action in Container widget.
  double? overallsum30;
  // Stores action output result for [Custom Action - selectseatprocess] action in Text widget.
  List<dynamic>? updatedselseat2;
  // Stores action output result for [Custom Action - sumprocess] action in Text widget.
  double? sum2;
  // Stores action output result for [Custom Action - discountprocess] action in Text widget.
  double? dicount2;
  // Stores action output result for [Custom Action - taxprocess] action in Text widget.
  double? taxsum2;
  // Stores action output result for [Custom Action - overallsum] action in Text widget.
  double? overallsum3;
  // Stores action output result for [Custom Action - selectseatprocess] action in Container widget.
  List<dynamic>? updatedselseat10;
  // Stores action output result for [Custom Action - sumprocess] action in Container widget.
  double? sum10;
  // Stores action output result for [Custom Action - discountprocess] action in Container widget.
  double? dicount10;
  // Stores action output result for [Custom Action - taxprocess] action in Container widget.
  double? taxsum10;
  // Stores action output result for [Custom Action - overallsum] action in Container widget.
  double? overallsum40;
  // Stores action output result for [Custom Action - selectseatprocess] action in Text widget.
  List<dynamic>? updatedselseat1;
  // Stores action output result for [Custom Action - sumprocess] action in Text widget.
  double? sum1;
  // Stores action output result for [Custom Action - discountprocess] action in Text widget.
  double? dicount1;
  // Stores action output result for [Custom Action - taxprocess] action in Text widget.
  double? taxsum1;
  // Stores action output result for [Custom Action - overallsum] action in Text widget.
  double? overallsum4;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
