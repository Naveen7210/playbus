import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'busticketlist_widget.dart' show BusticketlistWidget;
import 'package:flutter/material.dart';

class BusticketlistModel extends FlutterFlowModel<BusticketlistWidget> {
  ///  Local state fields for this page.

  List<dynamic> busoperators = [];
  void addToBusoperators(dynamic item) => busoperators.add(item);
  void removeFromBusoperators(dynamic item) => busoperators.remove(item);
  void removeAtIndexFromBusoperators(int index) => busoperators.removeAt(index);
  void insertAtIndexInBusoperators(int index, dynamic item) =>
      busoperators.insert(index, item);
  void updateBusoperatorsAtIndex(int index, Function(dynamic) updateFn) =>
      busoperators[index] = updateFn(busoperators[index]);

  DateTime? source;

  List<dynamic> lowergrid1 = [];
  void addToLowergrid1(dynamic item) => lowergrid1.add(item);
  void removeFromLowergrid1(dynamic item) => lowergrid1.remove(item);
  void removeAtIndexFromLowergrid1(int index) => lowergrid1.removeAt(index);
  void insertAtIndexInLowergrid1(int index, dynamic item) =>
      lowergrid1.insert(index, item);
  void updateLowergrid1AtIndex(int index, Function(dynamic) updateFn) =>
      lowergrid1[index] = updateFn(lowergrid1[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
