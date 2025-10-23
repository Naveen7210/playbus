import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'busphotos_model.dart';
export 'busphotos_model.dart';

class BusphotosWidget extends StatefulWidget {
  const BusphotosWidget({
    super.key,
    required this.photolists,
  });

  final List<dynamic>? photolists;

  @override
  State<BusphotosWidget> createState() => _BusphotosWidgetState();
}

class _BusphotosWidgetState extends State<BusphotosWidget> {
  late BusphotosModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BusphotosModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Builder(
        builder: (context) {
          final photos = widget.photolists!.toList();

          return ListView.builder(
            padding: EdgeInsets.fromLTRB(
              0,
              15.0,
              0,
              15.0,
            ),
            primary: false,
            scrollDirection: Axis.vertical,
            itemCount: photos.length,
            itemBuilder: (context, photosIndex) {
              final photosItem = photos[photosIndex];
              return Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 5.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: CachedNetworkImage(
                          fadeInDuration: Duration(milliseconds: 500),
                          fadeOutDuration: Duration(milliseconds: 500),
                          imageUrl: getJsonField(
                            photosItem,
                            r'''$.full_image_path''',
                          ).toString(),
                          width: double.infinity,
                          height: 150.0,
                          fit: BoxFit.cover,
                          alignment: Alignment(0.0, 0.0),
                        ),
                      ),
                      Text(
                        getJsonField(
                          photosItem,
                          r'''$.full_image_path''',
                        ).toString(),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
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
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
