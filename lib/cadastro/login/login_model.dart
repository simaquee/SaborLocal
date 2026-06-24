import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for E-mailLogin widget.
  FocusNode? eMailLoginFocusNode;
  TextEditingController? eMailLoginTextController;
  String? Function(BuildContext, String?)? eMailLoginTextControllerValidator;
  String? _eMailLoginTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'E-mail inválido.';
    }
    return null;
  }

  // State field(s) for Senhalogin widget.
  FocusNode? senhaloginFocusNode;
  TextEditingController? senhaloginTextController;
  late bool senhaloginVisibility;
  String? Function(BuildContext, String?)? senhaloginTextControllerValidator;
  String? _senhaloginTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 6) {
      return 'Verifique se você digitou sua senha corretamente.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (LoginApi)] action in entra_login widget.
  ApiCallResponse? apiResultolk;

  @override
  void initState(BuildContext context) {
    eMailLoginTextControllerValidator = _eMailLoginTextControllerValidator;
    senhaloginVisibility = false;
    senhaloginTextControllerValidator = _senhaloginTextControllerValidator;
  }

  @override
  void dispose() {
    eMailLoginFocusNode?.dispose();
    eMailLoginTextController?.dispose();

    senhaloginFocusNode?.dispose();
    senhaloginTextController?.dispose();
  }
}
