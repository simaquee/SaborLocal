import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'contador_model.dart';
export 'contador_model.dart';

class ContadorWidget extends StatefulWidget {
  const ContadorWidget({
    super.key,
    this.valorInicial,
    this.indexItem,
    this.estoqueMax,
  });

  final int? valorInicial;
  final int? indexItem;
  final int? estoqueMax;

  @override
  State<ContadorWidget> createState() => _ContadorWidgetState();
}

class _ContadorWidgetState extends State<ContadorWidget> {
  late ContadorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ContadorModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.92, 0.77),
      child: Container(
        width: 100.0,
        height: 35.0,
        decoration: BoxDecoration(
          color: Color(0xFFA67B5B),
          borderRadius: BorderRadius.circular(8.0),
          shape: BoxShape.rectangle,
        ),
        child: FlutterFlowCountController(
          decrementIconBuilder: (enabled) => Icon(
            Icons.remove_rounded,
            color: enabled
                ? FlutterFlowTheme.of(context).primaryText
                : FlutterFlowTheme.of(context).alternate,
            size: 20.0,
          ),
          incrementIconBuilder: (enabled) => Icon(
            Icons.add_rounded,
            color: enabled
                ? FlutterFlowTheme.of(context).primaryText
                : FlutterFlowTheme.of(context).alternate,
            size: 20.0,
          ),
          countBuilder: (count) => Text(
            count.toString(),
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.interTight(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  fontSize: 16.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          count: _model.countControllerValue ??= widget!.valorInicial!,
          updateCount: (count) async {
            safeSetState(() => _model.countControllerValue = count);
            FFAppState().updateCarrinhoProdutosAtIndex(
              widget!.indexItem!,
              (e) => e..quantidade = _model.countControllerValue,
            );
            FFAppState().update(() {});
          },
          stepSize: 1,
          minimum: 0,
          maximum: widget!.estoqueMax!,
          contentPadding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
        ),
      ),
    );
  }
}
