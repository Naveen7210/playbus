import '/flutter_flow/flutter_flow_util.dart';
import 'selectseat_widget.dart' show SelectseatWidget;
import 'package:flutter/material.dart';

class SelectseatModel extends FlutterFlowModel<SelectseatWidget> {
  ///  Local state fields for this component.

  bool seatab = false;

  bool pickuptab = false;

  bool droptab = false;

  List<dynamic> grid1item = [];
  void addToGrid1item(dynamic item) => grid1item.add(item);
  void removeFromGrid1item(dynamic item) => grid1item.remove(item);
  void removeAtIndexFromGrid1item(int index) => grid1item.removeAt(index);
  void insertAtIndexInGrid1item(int index, dynamic item) =>
      grid1item.insert(index, item);
  void updateGrid1itemAtIndex(int index, Function(dynamic) updateFn) =>
      grid1item[index] = updateFn(grid1item[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
