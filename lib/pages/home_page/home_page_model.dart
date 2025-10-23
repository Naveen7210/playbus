import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  List<dynamic> toproutes = [];
  void addToToproutes(dynamic item) => toproutes.add(item);
  void removeFromToproutes(dynamic item) => toproutes.remove(item);
  void removeAtIndexFromToproutes(int index) => toproutes.removeAt(index);
  void insertAtIndexInToproutes(int index, dynamic item) =>
      toproutes.insert(index, item);
  void updateToproutesAtIndex(int index, Function(dynamic) updateFn) =>
      toproutes[index] = updateFn(toproutes[index]);

  DateTime? journeydate;

  DateTime? returndate;

  List<dynamic> fromid = [];
  void addToFromid(dynamic item) => fromid.add(item);
  void removeFromFromid(dynamic item) => fromid.remove(item);
  void removeAtIndexFromFromid(int index) => fromid.removeAt(index);
  void insertAtIndexInFromid(int index, dynamic item) =>
      fromid.insert(index, item);
  void updateFromidAtIndex(int index, Function(dynamic) updateFn) =>
      fromid[index] = updateFn(fromid[index]);

  List<dynamic> fromname = [];
  void addToFromname(dynamic item) => fromname.add(item);
  void removeFromFromname(dynamic item) => fromname.remove(item);
  void removeAtIndexFromFromname(int index) => fromname.removeAt(index);
  void insertAtIndexInFromname(int index, dynamic item) =>
      fromname.insert(index, item);
  void updateFromnameAtIndex(int index, Function(dynamic) updateFn) =>
      fromname[index] = updateFn(fromname[index]);

  List<dynamic> toid = [];
  void addToToid(dynamic item) => toid.add(item);
  void removeFromToid(dynamic item) => toid.remove(item);
  void removeAtIndexFromToid(int index) => toid.removeAt(index);
  void insertAtIndexInToid(int index, dynamic item) => toid.insert(index, item);
  void updateToidAtIndex(int index, Function(dynamic) updateFn) =>
      toid[index] = updateFn(toid[index]);

  List<dynamic> toname = [];
  void addToToname(dynamic item) => toname.add(item);
  void removeFromToname(dynamic item) => toname.remove(item);
  void removeAtIndexFromToname(int index) => toname.removeAt(index);
  void insertAtIndexInToname(int index, dynamic item) =>
      toname.insert(index, item);
  void updateTonameAtIndex(int index, Function(dynamic) updateFn) =>
      toname[index] = updateFn(toname[index]);

  bool loadingscreen = false;

  bool searchtrip = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Triproutelist)] action in HomePage widget.
  ApiCallResponse? apiRouteist;
  // State field(s) for fromid widget.
  String? fromidValue;
  FormFieldController<String>? fromidValueController;
  // State field(s) for toid widget.
  String? toidValue;
  FormFieldController<String>? toidValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;
  DateTime? datePicked3;
  DateTime? datePicked4;
  DateTime? datePicked5;
  DateTime? datePicked6;
  DateTime? datePicked7;
  DateTime? datePicked8;
  // Stores action output result for [Backend Call - API (SearchTrip)] action in Button widget.
  ApiCallResponse? apiSearchtrip;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
