import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'busca_widget.dart' show BuscaWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BuscaModel extends FlutterFlowModel<BuscaWidget> {
  ///  Local state fields for this page.

  List<dynamic> resultjson = [];
  void addToResultjson(dynamic item) => resultjson.add(item);
  void removeFromResultjson(dynamic item) => resultjson.remove(item);
  void removeAtIndexFromResultjson(int index) => resultjson.removeAt(index);
  void insertAtIndexInResultjson(int index, dynamic item) =>
      resultjson.insert(index, item);
  void updateResultjsonAtIndex(int index, Function(dynamic) updateFn) =>
      resultjson[index] = updateFn(resultjson[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textFieldTextController;
  String? Function(BuildContext, String?)? textFieldTextControllerValidator;
  // Stores action output result for [Backend Call - API (Buscaproduto)] action in TextField widget.
  ApiCallResponse? apiResult4tm;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textFieldTextController?.dispose();
  }
}
