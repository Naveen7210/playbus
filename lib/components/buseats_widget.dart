import '/components/upperseat_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'buseats_model.dart';
export 'buseats_model.dart';

class BuseatsWidget extends StatefulWidget {
  const BuseatsWidget({
    super.key,
    this.gridlist1,
    this.gridlist2,
    this.gridlist3,
    this.gridlist4,
    this.uppergridlist1,
    this.uppergridlist2,
    this.uppergridlist3,
    this.uppergridlist4,
    int? lowercount1,
    int? lowercount2,
    int? lowercount3,
    int? lowercount4,
    int? uppercount1,
    int? uppercount2,
    int? uppercount3,
    int? uppercount4,
    this.lowerlen1,
    this.lowerlen2,
    this.lowerlen3,
    this.lowerlen4,
    this.upperlen1,
    this.upperlen2,
    this.upperlen3,
    this.upperlen4,
    this.seatfares,
    this.seatfarecount,
  })  : this.lowercount1 = lowercount1 ?? 0,
        this.lowercount2 = lowercount2 ?? 0,
        this.lowercount3 = lowercount3 ?? 0,
        this.lowercount4 = lowercount4 ?? 0,
        this.uppercount1 = uppercount1 ?? 0,
        this.uppercount2 = uppercount2 ?? 0,
        this.uppercount3 = uppercount3 ?? 0,
        this.uppercount4 = uppercount4 ?? 0;

  final List<dynamic>? gridlist1;
  final List<dynamic>? gridlist2;
  final List<dynamic>? gridlist3;
  final List<dynamic>? gridlist4;
  final List<dynamic>? uppergridlist1;
  final List<dynamic>? uppergridlist2;
  final List<dynamic>? uppergridlist3;
  final List<dynamic>? uppergridlist4;
  final int lowercount1;
  final int lowercount2;
  final int lowercount3;
  final int lowercount4;
  final int uppercount1;
  final int uppercount2;
  final int uppercount3;
  final int uppercount4;
  final double? lowerlen1;
  final double? lowerlen2;
  final double? lowerlen3;
  final double? lowerlen4;
  final double? upperlen1;
  final double? upperlen2;
  final double? upperlen3;
  final double? upperlen4;
  final List<dynamic>? seatfares;
  final double? seatfarecount;

  @override
  State<BuseatsWidget> createState() => _BuseatsWidgetState();
}

class _BuseatsWidgetState extends State<BuseatsWidget> {
  late BuseatsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BuseatsModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.lowerseat1 = widget.gridlist1!.toList().cast<dynamic>();
      _model.lowerseat2 = widget.gridlist2!.toList().cast<dynamic>();
      _model.lowerseat3 = widget.gridlist3!.toList().cast<dynamic>();
      _model.lowerseat4 = widget.gridlist4!.toList().cast<dynamic>();
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primary,
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 10.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Select Your Seats',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.close,
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            size: 30.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 15.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          width: 180.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).primary,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(8.0),
                              bottomRight: Radius.circular(0.0),
                              topLeft: Radius.circular(8.0),
                              topRight: Radius.circular(0.0),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 10.0, 0.0, 10.0),
                            child: Text(
                              'Lower',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            Navigator.pop(context);
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              useSafeArea: true,
                              context: context,
                              builder: (context) {
                                return Padding(
                                  padding: MediaQuery.viewInsetsOf(context),
                                  child: UpperseatWidget(
                                    gridlist1: widget.gridlist1,
                                    gridlist2: widget.gridlist2,
                                    gridlist3: widget.gridlist3,
                                    gridlist4: widget.gridlist4,
                                    uppergridlist1: widget.uppergridlist1,
                                    uppergridlist2: widget.uppergridlist2,
                                    uppergridlist3: widget.uppergridlist3,
                                    uppergridlist4: widget.uppergridlist4,
                                    lowercount1: widget.lowercount1,
                                    lowercount2: widget.lowercount2,
                                    lowercount3: widget.lowercount3,
                                    lowercount4: widget.lowercount4,
                                    uppercount1: widget.uppercount1,
                                    uppercount2: widget.uppercount2,
                                    uppercount3: widget.uppercount3,
                                    uppercount4: widget.uppercount4,
                                    lowerlen1: widget.lowerlen1,
                                    lowerlen2: widget.lowerlen2,
                                    lowerlen3: widget.lowerlen3,
                                    lowerlen4: widget.lowerlen4,
                                    upperlen1: widget.upperlen1,
                                    upperlen2: widget.upperlen2,
                                    upperlen3: widget.upperlen3,
                                    upperlen4: widget.upperlen4,
                                    seatfares: widget.seatfares,
                                    seatfarecount: widget.seatfarecount,
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));
                          },
                          child: Container(
                            width: 180.0,
                            height: 40.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).alternate,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(0.0),
                                bottomRight: Radius.circular(8.0),
                                topLeft: Radius.circular(0.0),
                                topRight: Radius.circular(8.0),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 10.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  Navigator.pop(context);
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    useSafeArea: true,
                                    context: context,
                                    builder: (context) {
                                      return Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: UpperseatWidget(
                                          gridlist1: widget.gridlist1,
                                          gridlist2: widget.gridlist2,
                                          gridlist3: widget.gridlist3,
                                          gridlist4: widget.gridlist4,
                                          uppergridlist1:
                                              widget.uppergridlist1,
                                          uppergridlist2:
                                              widget.uppergridlist2,
                                          uppergridlist3:
                                              widget.uppergridlist3,
                                          uppergridlist4:
                                              widget.uppergridlist4,
                                          lowercount1: widget.lowercount1,
                                          lowercount2: widget.lowercount2,
                                          lowercount3: widget.lowercount3,
                                          lowercount4: widget.lowercount4,
                                          uppercount1: widget.uppercount1,
                                          uppercount2: widget.uppercount2,
                                          uppercount3: widget.uppercount3,
                                          uppercount4: widget.uppercount4,
                                          lowerlen1: widget.lowerlen1,
                                          lowerlen2: widget.lowerlen2,
                                          lowerlen3: widget.lowerlen3,
                                          lowerlen4: widget.lowerlen4,
                                          upperlen1: widget.upperlen1,
                                          upperlen2: widget.upperlen2,
                                          upperlen3: widget.upperlen3,
                                          upperlen4: widget.upperlen4,
                                          seatfares: widget.seatfares,
                                          seatfarecount: widget.seatfarecount,
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));
                                },
                                child: Text(
                                  'Upper',
                                  textAlign: TextAlign.center,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 2.0)),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                      child: Container(
                        height: 50.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  _model.seatfaregrp = 0.0;
                                  _model.seatfarestatus = false;
                                  safeSetState(() {});
                                  _model.lowerseat1 = widget.gridlist1!
                                      .toList()
                                      .cast<dynamic>();
                                  _model.lowerseat2 = widget.gridlist2!
                                      .toList()
                                      .cast<dynamic>();
                                  _model.lowerseat3 = widget.gridlist3!
                                      .toList()
                                      .cast<dynamic>();
                                  _model.lowerseat4 = widget.gridlist4!
                                      .toList()
                                      .cast<dynamic>();
                                  safeSetState(() {});
                                },
                                child: Container(
                                  height: 50.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).primary,
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 10.0, 10.0, 10.0),
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        _model.seatfaregrp = 0.0;
                                        _model.seatfarestatus = false;
                                        safeSetState(() {});
                                        _model.lowerseat1 = widget.gridlist1!
                                            .toList()
                                            .cast<dynamic>();
                                        _model.lowerseat2 = widget.gridlist2!
                                            .toList()
                                            .cast<dynamic>();
                                        _model.lowerseat3 = widget.gridlist3!
                                            .toList()
                                            .cast<dynamic>();
                                        _model.lowerseat4 = widget.gridlist4!
                                            .toList()
                                            .cast<dynamic>();
                                        safeSetState(() {});
                                      },
                                      child: Text(
                                        'All Seats',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 280.0,
                                    decoration: BoxDecoration(),
                                    child: Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Builder(
                                        builder: (context) {
                                          final seatfares =
                                              widget.seatfares?.toList() ?? [];

                                          return SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: List.generate(
                                                  seatfares.length,
                                                  (seatfaresIndex) {
                                                final seatfaresItem =
                                                    seatfares[seatfaresIndex];
                                                return Container(
                                                  constraints: BoxConstraints(
                                                    minWidth: 80.0,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4.0),
                                                  ),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Stack(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            1.0, 0.0),
                                                    children: [
                                                      InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          _model.seatfaregrp =
                                                              getJsonField(
                                                            seatfaresItem,
                                                            r'''$.fare''',
                                                          );
                                                          _model.seatfarestatus =
                                                              true;
                                                          safeSetState(() {});
                                                          _model.lowerseat1 =
                                                              widget.gridlist1!
                                                                  .toList()
                                                                  .cast<
                                                                      dynamic>();
                                                          _model.lowerseat2 =
                                                              widget.gridlist2!
                                                                  .toList()
                                                                  .cast<
                                                                      dynamic>();
                                                          _model.lowerseat3 =
                                                              widget.gridlist3!
                                                                  .toList()
                                                                  .cast<
                                                                      dynamic>();
                                                          _model.lowerseat4 =
                                                              widget.gridlist4!
                                                                  .toList()
                                                                  .cast<
                                                                      dynamic>();
                                                          safeSetState(() {});
                                                          _model.griditem =
                                                              await actions
                                                                  .lowerseatgrp(
                                                            widget.gridlist1!
                                                                .toList(),
                                                            widget.gridlist2!
                                                                .toList(),
                                                            widget.gridlist3!
                                                                .toList(),
                                                            widget.gridlist4!
                                                                .toList(),
                                                          );
                                                          _model.lowerseat1 =
                                                              _model.griditem!
                                                                  .toList()
                                                                  .cast<
                                                                      dynamic>();
                                                          safeSetState(() {});

                                                          safeSetState(() {});
                                                        },
                                                        child: Container(
                                                          constraints:
                                                              BoxConstraints(
                                                            minWidth: 80.0,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(),
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  -1.0, 0.0),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        15.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                _model.seatfaregrp =
                                                                    getJsonField(
                                                                  seatfaresItem,
                                                                  r'''$.fare''',
                                                                );
                                                                _model.seatfarestatus =
                                                                    true;
                                                                safeSetState(
                                                                    () {});
                                                                _model.lowerseat1 = widget
                                                                    .gridlist1!
                                                                    .toList()
                                                                    .cast<
                                                                        dynamic>();
                                                                _model.lowerseat2 = widget
                                                                    .gridlist2!
                                                                    .toList()
                                                                    .cast<
                                                                        dynamic>();
                                                                _model.lowerseat3 = widget
                                                                    .gridlist3!
                                                                    .toList()
                                                                    .cast<
                                                                        dynamic>();
                                                                _model.lowerseat4 = widget
                                                                    .gridlist4!
                                                                    .toList()
                                                                    .cast<
                                                                        dynamic>();
                                                                safeSetState(
                                                                    () {});
                                                                _model.griditems2 =
                                                                    await actions
                                                                        .lowerseatgrp(
                                                                  widget
                                                                      .gridlist1!
                                                                      .toList(),
                                                                  widget
                                                                      .gridlist2!
                                                                      .toList(),
                                                                  widget
                                                                      .gridlist3!
                                                                      .toList(),
                                                                  widget
                                                                      .gridlist4!
                                                                      .toList(),
                                                                );
                                                                _model.lowerseat1 = widget
                                                                    .gridlist2!
                                                                    .toList()
                                                                    .cast<
                                                                        dynamic>();
                                                                safeSetState(
                                                                    () {});

                                                                safeSetState(
                                                                    () {});
                                                              },
                                                              child: Text(
                                                                getJsonField(
                                                                  seatfaresItem,
                                                                  r'''$.fare''',
                                                                ).toString(),
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    2.0,
                                                                    0.0),
                                                        child: Container(
                                                          height: 45.0,
                                                          constraints:
                                                              BoxConstraints(
                                                            minWidth: 20.0,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .tertiary,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4.0),
                                                          ),
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              _model.seatfaregrp =
                                                                  getJsonField(
                                                                seatfaresItem,
                                                                r'''$.fare''',
                                                              );
                                                              _model.seatfarestatus =
                                                                  true;
                                                              safeSetState(
                                                                  () {});
                                                              _model.lowerseat1 =
                                                                  widget
                                                                      .gridlist1!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                              _model.lowerseat2 =
                                                                  widget
                                                                      .gridlist2!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                              _model.lowerseat3 =
                                                                  widget
                                                                      .gridlist3!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                              _model.lowerseat4 =
                                                                  widget
                                                                      .gridlist4!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                              safeSetState(
                                                                  () {});
                                                              _model.griditems =
                                                                  await actions
                                                                      .lowerseatgrp(
                                                                widget
                                                                    .gridlist1!
                                                                    .toList(),
                                                                widget
                                                                    .gridlist2!
                                                                    .toList(),
                                                                widget
                                                                    .gridlist3!
                                                                    .toList(),
                                                                widget
                                                                    .gridlist4!
                                                                    .toList(),
                                                              );
                                                              _model.lowerseat1 =
                                                                  widget
                                                                      .gridlist2!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                              safeSetState(
                                                                  () {});

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Text(
                                                              getJsonField(
                                                                seatfaresItem,
                                                                r'''$.count''',
                                                              ).toString(),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    fontSize:
                                                                        12.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }).divide(SizedBox(width: 5.0)),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ].divide(SizedBox(width: 5.0)),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).tertiary,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(0.0),
                                bottomRight: Radius.circular(0.0),
                                topLeft: Radius.circular(4.0),
                                topRight: Radius.circular(4.0),
                              ),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).tertiary,
                                width: 2.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 5.0, 10.0, 5.0),
                              child: Text(
                                'Selected Seats',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(4.0),
                                bottomRight: Radius.circular(4.0),
                                topLeft: Radius.circular(0.0),
                                topRight: Radius.circular(4.0),
                              ),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).tertiary,
                                width: 2.0,
                              ),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 10.0, 10.0, 10.0),
                                child: Builder(
                                  builder: (context) {
                                    final selectedseatitems =
                                        FFAppState().selectedseats.toList();

                                    return Wrap(
                                      spacing: 15.0,
                                      runSpacing: 20.0,
                                      alignment: WrapAlignment.start,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.start,
                                      direction: Axis.horizontal,
                                      runAlignment: WrapAlignment.start,
                                      verticalDirection: VerticalDirection.down,
                                      clipBehavior: Clip.none,
                                      children: List.generate(
                                          selectedseatitems.length,
                                          (selectedseatitemsIndex) {
                                        final selectedseatitemsItem =
                                            selectedseatitems[
                                                selectedseatitemsIndex];
                                        return Stack(
                                          alignment:
                                              AlignmentDirectional(0.0, -1.0),
                                          children: [
                                            Container(
                                              width: 50.0,
                                              height: 50.0,
                                              decoration: BoxDecoration(
                                                color: Color(0xFF8BC34A),
                                                borderRadius:
                                                    BorderRadius.circular(4.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  width: 2.0,
                                                ),
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                getJsonField(
                                                  selectedseatitemsItem,
                                                  r'''$.seatno''',
                                                ).toString(),
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ),
                                            Container(
                                              width: 40.0,
                                              height: 6.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                borderRadius: BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(8.0),
                                                  bottomRight:
                                                      Radius.circular(8.0),
                                                  topLeft: Radius.circular(0.0),
                                                  topRight:
                                                      Radius.circular(0.0),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).alternate,
                                width: 2.0,
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 15.0, 50.0, 10.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                        ),
                                        child: Text(
                                          'Door',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          child: Image.asset(
                                            'assets/images/steering-wheel.png',
                                            height: 30.0,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 20.0, 0.0, 20.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Expanded(
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Builder(
                                                builder: (context) {
                                                  final griditem4 = _model
                                                      .lowerseat4
                                                      .toList();

                                                  return Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: List.generate(
                                                        griditem4.length,
                                                        (griditem4Index) {
                                                      final griditem4Item =
                                                          griditem4[
                                                              griditem4Index];
                                                      return Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 1.0),
                                                        children: [
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              await Future
                                                                  .wait([
                                                                Future(
                                                                    () async {
                                                                  _model.updatedseats =
                                                                      await actions
                                                                          .selectseatprocess(
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.seatFare''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.seatStatus.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.seatGendar.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.seatName''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.code''',
                                                                    ).toString(),
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState().selectedseats = _model
                                                                      .updatedseats!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                                Future(
                                                                    () async {
                                                                  _model.sum40 =
                                                                      await actions
                                                                          .sumprocess(
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState()
                                                                          .seatsum =
                                                                      _model
                                                                          .sum40!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.dicount40 =
                                                                      await actions
                                                                          .discountprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                  );
                                                                  FFAppState()
                                                                          .discountsum =
                                                                      _model
                                                                          .dicount40!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.taxsum40 =
                                                                      await actions
                                                                          .taxprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                    FFAppState()
                                                                        .discountsum,
                                                                  );
                                                                  FFAppState()
                                                                          .taxsum =
                                                                      _model
                                                                          .taxsum40!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.overallsum10 =
                                                                      await actions
                                                                          .overallsum(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    FFAppState()
                                                                        .discountsum,
                                                                    FFAppState()
                                                                        .taxsum,
                                                                  );
                                                                  FFAppState()
                                                                          .overallsum =
                                                                      _model
                                                                          .overallsum10!;
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                              ]);

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Container(
                                                              constraints:
                                                                  BoxConstraints(
                                                                minWidth: 50.0,
                                                                minHeight: widget
                                                                    .lowerlen4!,
                                                                maxWidth: 50.0,
                                                                maxHeight: widget
                                                                    .lowerlen4!,
                                                              ),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: (String status,
                                                                        String
                                                                            gender,
                                                                        String
                                                                            seatfare,
                                                                        String
                                                                            seatfaregrp,
                                                                        bool
                                                                            seafarestatus) {
                                                                  return (status ==
                                                                              "BO" &&
                                                                          gender ==
                                                                              "F")
                                                                      ? Color(
                                                                          0xFFFF1493)
                                                                      : (status == "BO" &&
                                                                              (gender == "M" || gender == "A"))
                                                                          ? Color(0xFF0000CD)
                                                                          : ((seatfare != seatfaregrp) && (seafarestatus == 1 || seafarestatus == '1'))
                                                                              ? Color(0xFF808080)
                                                                              : Color(0xFFFFFFFF);
                                                                }(
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.seatStatus.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.seatGendar.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem4Item,
                                                                      r'''$.seatFare''',
                                                                    )
                                                                        .toString(),
                                                                    _model
                                                                        .seatfaregrp!
                                                                        .toString(),
                                                                    _model
                                                                        .seatfarestatus),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            4.0),
                                                                border:
                                                                    Border.all(
                                                                  width: 2.0,
                                                                ),
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  await Future
                                                                      .wait([
                                                                    Future(
                                                                        () async {
                                                                      _model.updatedselseats =
                                                                          await actions
                                                                              .selectseatprocess(
                                                                        getJsonField(
                                                                          griditem4Item,
                                                                          r'''$.seatFare''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem4Item,
                                                                          r'''$.seatStatus.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem4Item,
                                                                          r'''$.seatGendar.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem4Item,
                                                                          r'''$.seatName''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem4Item,
                                                                          r'''$.code''',
                                                                        ).toString(),
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState().selectedseats = _model
                                                                          .updatedselseats!
                                                                          .toList()
                                                                          .cast<
                                                                              dynamic>();
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      _model.sum4 =
                                                                          await actions
                                                                              .sumprocess(
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState()
                                                                              .seatsum =
                                                                          _model
                                                                              .sum4!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.dicount4 =
                                                                          await actions
                                                                              .discountprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                      );
                                                                      FFAppState()
                                                                              .discountsum =
                                                                          _model
                                                                              .dicount4!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.taxsum4 =
                                                                          await actions
                                                                              .taxprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                      );
                                                                      FFAppState()
                                                                              .taxsum =
                                                                          _model
                                                                              .taxsum4!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.overallsum1 =
                                                                          await actions
                                                                              .overallsum(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                        FFAppState()
                                                                            .taxsum,
                                                                      );
                                                                      FFAppState()
                                                                              .overallsum =
                                                                          _model
                                                                              .overallsum1!;
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                  ]);

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                child: Text(
                                                                  getJsonField(
                                                                    griditem4Item,
                                                                    r'''$.seatName''',
                                                                  ).toString(),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: (String status,
                                                                                String gender) {
                                                                          return status == "BO"
                                                                              ? Color(0xFFFFFFFF)
                                                                              : Color(0xFF000000);
                                                                        }(
                                                                            getJsonField(
                                                                              griditem4Item,
                                                                              r'''$.seatStatus.code''',
                                                                            ).toString(),
                                                                            getJsonField(
                                                                              griditem4Item,
                                                                              r'''$.seatGendar.code''',
                                                                            ).toString()),
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 40.0,
                                                            height: 8.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .tertiary,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topLeft: Radius
                                                                    .circular(
                                                                        8.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        8.0),
                                                              ),
                                                            ),
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, -1.0),
                                                          ),
                                                        ],
                                                      );
                                                    }).divide(
                                                        SizedBox(height: 10.0)),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Builder(
                                                builder: (context) {
                                                  final griditem3 = _model
                                                      .lowerseat3
                                                      .toList();

                                                  return Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: List.generate(
                                                        griditem3.length,
                                                        (griditem3Index) {
                                                      final griditem3Item =
                                                          griditem3[
                                                              griditem3Index];
                                                      return Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 1.0),
                                                        children: [
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              await Future
                                                                  .wait([
                                                                Future(
                                                                    () async {
                                                                  _model.updatedselseat30 =
                                                                      await actions
                                                                          .selectseatprocess(
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.seatFare''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.seatStatus.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.seatGendar.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.seatName''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.code''',
                                                                    ).toString(),
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState().selectedseats = _model
                                                                      .updatedselseat30!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                                Future(
                                                                    () async {
                                                                  _model.sum30 =
                                                                      await actions
                                                                          .sumprocess(
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState()
                                                                          .seatsum =
                                                                      _model
                                                                          .sum30!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.dicount30 =
                                                                      await actions
                                                                          .discountprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                  );
                                                                  FFAppState()
                                                                          .discountsum =
                                                                      _model
                                                                          .dicount30!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.overallsum20 =
                                                                      await actions
                                                                          .taxprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                    FFAppState()
                                                                        .discountsum,
                                                                  );
                                                                  FFAppState()
                                                                          .taxsum =
                                                                      _model
                                                                          .overallsum20!;
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                              ]);

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Container(
                                                              constraints:
                                                                  BoxConstraints(
                                                                minWidth: 50.0,
                                                                minHeight: widget
                                                                    .lowerlen3!,
                                                                maxWidth: 50.0,
                                                                maxHeight: widget
                                                                    .lowerlen3!,
                                                              ),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: (String status,
                                                                        String
                                                                            gender,
                                                                        String
                                                                            seatfare,
                                                                        String
                                                                            seatfaregrp,
                                                                        String
                                                                            seafarestatus) {
                                                                  return (status ==
                                                                              "BO" &&
                                                                          gender ==
                                                                              "F")
                                                                      ? Color(
                                                                          0xFFFF1493)
                                                                      : (status == "BO" &&
                                                                              (gender == "M" || gender == "A"))
                                                                          ? Color(0xFF0000CD)
                                                                          : ((seatfare != seatfaregrp) && (seafarestatus == 1 || seafarestatus == '1'))
                                                                              ? Color(0xFF808080)
                                                                              : Color(0xFFFFFFFF);
                                                                }(
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.seatStatus.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.seatGendar.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem3Item,
                                                                      r'''$.seatFare''',
                                                                    )
                                                                        .toString(),
                                                                    _model
                                                                        .seatfaregrp!
                                                                        .toString(),
                                                                    _model
                                                                        .seatfarestatus
                                                                        .toString()),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            4.0),
                                                                border:
                                                                    Border.all(
                                                                  width: 2.0,
                                                                ),
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  await Future
                                                                      .wait([
                                                                    Future(
                                                                        () async {
                                                                      _model.updatedselseat3 =
                                                                          await actions
                                                                              .selectseatprocess(
                                                                        getJsonField(
                                                                          griditem3Item,
                                                                          r'''$.seatFare''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem3Item,
                                                                          r'''$.seatStatus.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem3Item,
                                                                          r'''$.seatGendar.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem3Item,
                                                                          r'''$.seatName''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem3Item,
                                                                          r'''$.code''',
                                                                        ).toString(),
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState().selectedseats = _model
                                                                          .updatedselseat3!
                                                                          .toList()
                                                                          .cast<
                                                                              dynamic>();
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      _model.sum3 =
                                                                          await actions
                                                                              .sumprocess(
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState()
                                                                              .seatsum =
                                                                          _model
                                                                              .sum3!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.dicount3 =
                                                                          await actions
                                                                              .discountprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                      );
                                                                      FFAppState()
                                                                              .discountsum =
                                                                          _model
                                                                              .dicount3!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.taxsum3 =
                                                                          await actions
                                                                              .taxprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                      );
                                                                      FFAppState()
                                                                              .taxsum =
                                                                          _model
                                                                              .taxsum3!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.overallsum2 =
                                                                          await actions
                                                                              .overallsum(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                        FFAppState()
                                                                            .taxsum,
                                                                      );
                                                                      FFAppState()
                                                                              .overallsum =
                                                                          _model
                                                                              .overallsum2!;
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                  ]);

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                child: Text(
                                                                  getJsonField(
                                                                    griditem3Item,
                                                                    r'''$.seatName''',
                                                                  ).toString(),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: (String status,
                                                                                String gender) {
                                                                          return status == "BO"
                                                                              ? Color(0xFFFFFFFF)
                                                                              : Color(0xFF000000);
                                                                        }(
                                                                            getJsonField(
                                                                              griditem3Item,
                                                                              r'''$.seatStatus.code''',
                                                                            ).toString(),
                                                                            getJsonField(
                                                                              griditem3Item,
                                                                              r'''$.seatGendar.code''',
                                                                            ).toString()),
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 40.0,
                                                            height: 8.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .tertiary,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topLeft: Radius
                                                                    .circular(
                                                                        8.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        8.0),
                                                              ),
                                                            ),
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, -1.0),
                                                          ),
                                                        ],
                                                      );
                                                    }).divide(
                                                        SizedBox(height: 10.0)),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Builder(
                                                builder: (context) {
                                                  final griditem2 = _model
                                                      .lowerseat2
                                                      .toList();

                                                  return Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: List.generate(
                                                        griditem2.length,
                                                        (griditem2Index) {
                                                      final griditem2Item =
                                                          griditem2[
                                                              griditem2Index];
                                                      return Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 1.0),
                                                        children: [
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              await Future
                                                                  .wait([
                                                                Future(
                                                                    () async {
                                                                  _model.updatedselseat20 =
                                                                      await actions
                                                                          .selectseatprocess(
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.seatFare''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.seatStatus.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.seatGendar.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.seatName''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.code''',
                                                                    ).toString(),
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState().selectedseats = _model
                                                                      .updatedselseat20!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                                Future(
                                                                    () async {
                                                                  _model.sum20 =
                                                                      await actions
                                                                          .sumprocess(
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState()
                                                                          .seatsum =
                                                                      _model
                                                                          .sum20!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.dicount20 =
                                                                      await actions
                                                                          .discountprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                  );
                                                                  FFAppState()
                                                                          .discountsum =
                                                                      _model
                                                                          .dicount20!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.taxsum20 =
                                                                      await actions
                                                                          .taxprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                    FFAppState()
                                                                        .discountsum,
                                                                  );
                                                                  FFAppState()
                                                                          .taxsum =
                                                                      _model
                                                                          .taxsum20!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.overallsum30 =
                                                                      await actions
                                                                          .overallsum(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    FFAppState()
                                                                        .discountsum,
                                                                    FFAppState()
                                                                        .taxsum,
                                                                  );
                                                                  FFAppState()
                                                                          .overallsum =
                                                                      _model
                                                                          .overallsum30!;
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                              ]);

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Container(
                                                              constraints:
                                                                  BoxConstraints(
                                                                minWidth: 50.0,
                                                                minHeight: widget
                                                                    .lowerlen2!,
                                                                maxWidth: 50.0,
                                                                maxHeight: widget
                                                                    .lowerlen2!,
                                                              ),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: (String status,
                                                                        String
                                                                            gender,
                                                                        String
                                                                            seatfare,
                                                                        String
                                                                            seatfaregrp,
                                                                        String
                                                                            seafarestatus) {
                                                                  return (status ==
                                                                              "BO" &&
                                                                          gender ==
                                                                              "F")
                                                                      ? Color(
                                                                          0xFFFF1493)
                                                                      : (status == "BO" &&
                                                                              (gender == "M" || gender == "A"))
                                                                          ? Color(0xFF0000CD)
                                                                          : ((seatfare != seatfaregrp) && (seafarestatus == 1 || seafarestatus == '1'))
                                                                              ? Color(0xFF808080)
                                                                              : Color(0xFFFFFFFF);
                                                                }(
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.seatStatus.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.seatGendar.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem2Item,
                                                                      r'''$.seatFare''',
                                                                    )
                                                                        .toString(),
                                                                    _model
                                                                        .seatfaregrp!
                                                                        .toString(),
                                                                    _model
                                                                        .seatfarestatus
                                                                        .toString()),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            4.0),
                                                                border:
                                                                    Border.all(
                                                                  width: 2.0,
                                                                ),
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  await Future
                                                                      .wait([
                                                                    Future(
                                                                        () async {
                                                                      _model.updatedselseat2 =
                                                                          await actions
                                                                              .selectseatprocess(
                                                                        getJsonField(
                                                                          griditem2Item,
                                                                          r'''$.seatFare''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem2Item,
                                                                          r'''$.seatStatus.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem2Item,
                                                                          r'''$.seatGendar.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem2Item,
                                                                          r'''$.seatName''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem2Item,
                                                                          r'''$.code''',
                                                                        ).toString(),
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState().selectedseats = _model
                                                                          .updatedselseat2!
                                                                          .toList()
                                                                          .cast<
                                                                              dynamic>();
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      _model.sum2 =
                                                                          await actions
                                                                              .sumprocess(
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState()
                                                                              .seatsum =
                                                                          _model
                                                                              .sum2!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.dicount2 =
                                                                          await actions
                                                                              .discountprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                      );
                                                                      FFAppState()
                                                                              .discountsum =
                                                                          _model
                                                                              .dicount2!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.taxsum2 =
                                                                          await actions
                                                                              .taxprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                      );
                                                                      FFAppState()
                                                                              .taxsum =
                                                                          _model
                                                                              .taxsum2!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.overallsum3 =
                                                                          await actions
                                                                              .overallsum(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                        FFAppState()
                                                                            .taxsum,
                                                                      );
                                                                      FFAppState()
                                                                              .overallsum =
                                                                          _model
                                                                              .overallsum3!;
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                  ]);

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                child: Text(
                                                                  getJsonField(
                                                                    griditem2Item,
                                                                    r'''$.seatName''',
                                                                  ).toString(),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: (String status,
                                                                                String gender) {
                                                                          return status == "BO"
                                                                              ? Color(0xFFFFFFFF)
                                                                              : Color(0xFF000000);
                                                                        }(
                                                                            getJsonField(
                                                                              griditem2Item,
                                                                              r'''$.seatStatus.code''',
                                                                            ).toString(),
                                                                            getJsonField(
                                                                              griditem2Item,
                                                                              r'''$.seatGendar.code''',
                                                                            ).toString()),
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 40.0,
                                                            height: 8.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .tertiary,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topLeft: Radius
                                                                    .circular(
                                                                        8.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        8.0),
                                                              ),
                                                            ),
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, -1.0),
                                                          ),
                                                        ],
                                                      );
                                                    }).divide(
                                                        SizedBox(height: 10.0)),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Builder(
                                                builder: (context) {
                                                  final griditem1 = _model
                                                      .lowerseat1
                                                      .toList();

                                                  return Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: List.generate(
                                                        griditem1.length,
                                                        (griditem1Index) {
                                                      final griditem1Item =
                                                          griditem1[
                                                              griditem1Index];
                                                      return Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 1.0),
                                                        children: [
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              await Future
                                                                  .wait([
                                                                Future(
                                                                    () async {
                                                                  _model.updatedselseat10 =
                                                                      await actions
                                                                          .selectseatprocess(
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.seatFare''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.seatStatus.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.seatGendar.code''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.seatName''',
                                                                    ).toString(),
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.code''',
                                                                    ).toString(),
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState().selectedseats = _model
                                                                      .updatedselseat10!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                                Future(
                                                                    () async {
                                                                  _model.sum10 =
                                                                      await actions
                                                                          .sumprocess(
                                                                    FFAppState()
                                                                        .selectedseats
                                                                        .toList(),
                                                                  );
                                                                  FFAppState()
                                                                          .seatsum =
                                                                      _model
                                                                          .sum10!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.dicount10 =
                                                                      await actions
                                                                          .discountprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                  );
                                                                  FFAppState()
                                                                          .discountsum =
                                                                      _model
                                                                          .dicount10!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.taxsum10 =
                                                                      await actions
                                                                          .taxprocess(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    5.00,
                                                                    FFAppState()
                                                                        .discountsum,
                                                                  );
                                                                  FFAppState()
                                                                          .taxsum =
                                                                      _model
                                                                          .taxsum10!;
                                                                  safeSetState(
                                                                      () {});
                                                                  _model.overallsum40 =
                                                                      await actions
                                                                          .overallsum(
                                                                    FFAppState()
                                                                        .seatsum,
                                                                    FFAppState()
                                                                        .discountsum,
                                                                    FFAppState()
                                                                        .taxsum,
                                                                  );
                                                                  FFAppState()
                                                                          .overallsum =
                                                                      _model
                                                                          .overallsum40!;
                                                                  safeSetState(
                                                                      () {});
                                                                }),
                                                              ]);

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Container(
                                                              constraints:
                                                                  BoxConstraints(
                                                                minWidth: 50.0,
                                                                minHeight: widget
                                                                    .lowerlen1!,
                                                                maxWidth: 50.0,
                                                                maxHeight: widget
                                                                    .lowerlen1!,
                                                              ),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: (String status,
                                                                        String
                                                                            gender,
                                                                        String
                                                                            seatfare,
                                                                        String
                                                                            seatfaregrp,
                                                                        String
                                                                            seafarestatus) {
                                                                  return (status ==
                                                                              "BO" &&
                                                                          gender ==
                                                                              "F")
                                                                      ? Color(
                                                                          0xFFFF1493)
                                                                      : (status == "BO" &&
                                                                              (gender == "M" || gender == "A"))
                                                                          ? Color(0xFF0000CD)
                                                                          : ((seatfare != seatfaregrp) && (seafarestatus == 1 || seafarestatus == '1'))
                                                                              ? Color(0xFF808080)
                                                                              : Color(0xFFFFFFFF);
                                                                }(
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.seatStatus.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.seatGendar.code''',
                                                                    )
                                                                        .toString(),
                                                                    getJsonField(
                                                                      griditem1Item,
                                                                      r'''$.seatFare''',
                                                                    )
                                                                        .toString(),
                                                                    _model
                                                                        .seatfaregrp!
                                                                        .toString(),
                                                                    _model
                                                                        .seatfarestatus
                                                                        .toString()),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            4.0),
                                                                border:
                                                                    Border.all(
                                                                  width: 2.0,
                                                                ),
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  await Future
                                                                      .wait([
                                                                    Future(
                                                                        () async {
                                                                      _model.updatedselseat1 =
                                                                          await actions
                                                                              .selectseatprocess(
                                                                        getJsonField(
                                                                          griditem1Item,
                                                                          r'''$.seatFare''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem1Item,
                                                                          r'''$.seatStatus.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem1Item,
                                                                          r'''$.seatGendar.code''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem1Item,
                                                                          r'''$.seatName''',
                                                                        ).toString(),
                                                                        getJsonField(
                                                                          griditem1Item,
                                                                          r'''$.code''',
                                                                        ).toString(),
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState().selectedseats = _model
                                                                          .updatedselseat1!
                                                                          .toList()
                                                                          .cast<
                                                                              dynamic>();
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                    Future(
                                                                        () async {
                                                                      _model.sum1 =
                                                                          await actions
                                                                              .sumprocess(
                                                                        FFAppState()
                                                                            .selectedseats
                                                                            .toList(),
                                                                      );
                                                                      FFAppState()
                                                                              .seatsum =
                                                                          _model
                                                                              .sum1!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.dicount1 =
                                                                          await actions
                                                                              .discountprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                      );
                                                                      FFAppState()
                                                                              .discountsum =
                                                                          _model
                                                                              .dicount1!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.taxsum1 =
                                                                          await actions
                                                                              .taxprocess(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        5.00,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                      );
                                                                      FFAppState()
                                                                              .taxsum =
                                                                          _model
                                                                              .taxsum1!;
                                                                      safeSetState(
                                                                          () {});
                                                                      _model.overallsum4 =
                                                                          await actions
                                                                              .overallsum(
                                                                        FFAppState()
                                                                            .seatsum,
                                                                        FFAppState()
                                                                            .discountsum,
                                                                        FFAppState()
                                                                            .taxsum,
                                                                      );
                                                                      FFAppState()
                                                                              .overallsum =
                                                                          _model
                                                                              .overallsum4!;
                                                                      safeSetState(
                                                                          () {});
                                                                    }),
                                                                  ]);

                                                                  safeSetState(
                                                                      () {});
                                                                },
                                                                child: Text(
                                                                  getJsonField(
                                                                    griditem1Item,
                                                                    r'''$.seatName''',
                                                                  ).toString(),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .inter(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                        color: (String status,
                                                                                String gender) {
                                                                          return status == "BO"
                                                                              ? Color(0xFFFFFFFF)
                                                                              : Color(0xFF000000);
                                                                        }(
                                                                            getJsonField(
                                                                              griditem1Item,
                                                                              r'''$.seatStatus.code''',
                                                                            ).toString(),
                                                                            getJsonField(
                                                                              griditem1Item,
                                                                              r'''$.seatGendar.code''',
                                                                            ).toString()),
                                                                        fontSize:
                                                                            18.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Container(
                                                            width: 40.0,
                                                            height: 8.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .tertiary,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        0.0),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        0.0),
                                                                topLeft: Radius
                                                                    .circular(
                                                                        8.0),
                                                                topRight: Radius
                                                                    .circular(
                                                                        8.0),
                                                              ),
                                                            ),
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, -1.0),
                                                          ),
                                                        ],
                                                      );
                                                    }).divide(
                                                        SizedBox(height: 10.0)),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    child: Wrap(
                      spacing: 60.0,
                      runSpacing: 10.0,
                      alignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      direction: Axis.horizontal,
                      runAlignment: WrapAlignment.start,
                      verticalDirection: VerticalDirection.down,
                      clipBehavior: Clip.none,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  width: 2.0,
                                ),
                              ),
                              child: Stack(
                                alignment: AlignmentDirectional(1.0, 0.0),
                                children: [
                                  Container(
                                    width: 80.0,
                                    height: 40.0,
                                    decoration: BoxDecoration(),
                                  ),
                                  Container(
                                    width: 8.0,
                                    height: 35.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).tertiary,
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(8.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(8.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Available Seats',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(height: 5.0)),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFF8BC34A),
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  width: 2.0,
                                ),
                              ),
                              child: Stack(
                                alignment: AlignmentDirectional(1.0, 0.0),
                                children: [
                                  Container(
                                    width: 80.0,
                                    height: 40.0,
                                    decoration: BoxDecoration(),
                                  ),
                                  Container(
                                    width: 8.0,
                                    height: 35.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).tertiary,
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(8.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(8.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Selected Seats',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(height: 5.0)),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFFF1493),
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  width: 2.0,
                                ),
                              ),
                              child: Stack(
                                alignment: AlignmentDirectional(1.0, 0.0),
                                children: [
                                  Container(
                                    width: 80.0,
                                    height: 40.0,
                                    decoration: BoxDecoration(),
                                  ),
                                  Container(
                                    width: 8.0,
                                    height: 35.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).tertiary,
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(8.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(8.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Female Seats',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(height: 5.0)),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFF0000CD),
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  width: 2.0,
                                ),
                              ),
                              child: Stack(
                                alignment: AlignmentDirectional(1.0, 0.0),
                                children: [
                                  Container(
                                    width: 80.0,
                                    height: 40.0,
                                    decoration: BoxDecoration(),
                                  ),
                                  Container(
                                    width: 8.0,
                                    height: 35.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).tertiary,
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(8.0),
                                        bottomRight: Radius.circular(0.0),
                                        topLeft: Radius.circular(8.0),
                                        topRight: Radius.circular(0.0),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Male Seats',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(height: 5.0)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
