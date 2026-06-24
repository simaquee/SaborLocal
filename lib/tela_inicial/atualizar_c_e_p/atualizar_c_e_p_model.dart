import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'atualizar_c_e_p_widget.dart' show AtualizarCEPWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AtualizarCEPModel extends FlutterFlowModel<AtualizarCEPWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldcep widget.
  FocusNode? textFieldcepFocusNode;
  TextEditingController? textFieldcepTextController;
  String? Function(BuildContext, String?)? textFieldcepTextControllerValidator;
  String? _textFieldcepTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 8) {
      return 'Insira um CEP válido.';
    }
    if (val.length > 8) {
      return 'Insira um CEP válido.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (conCep)] action in Button widget.
  ApiCallResponse? apiResultadocep;
  // State field(s) for TextFieldrua widget.
  FocusNode? textFieldruaFocusNode;
  TextEditingController? textFieldruaTextController;
  String? Function(BuildContext, String?)? textFieldruaTextControllerValidator;
  String? _textFieldruaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    return null;
  }

  // State field(s) for TextFieldbairro widget.
  FocusNode? textFieldbairroFocusNode;
  TextEditingController? textFieldbairroTextController;
  String? Function(BuildContext, String?)?
      textFieldbairroTextControllerValidator;
  String? _textFieldbairroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    return null;
  }

  // State field(s) for TextFieldnumero widget.
  FocusNode? textFieldnumeroFocusNode;
  TextEditingController? textFieldnumeroTextController;
  String? Function(BuildContext, String?)?
      textFieldnumeroTextControllerValidator;
  String? _textFieldnumeroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    return null;
  }

  // State field(s) for TextFieldcomplemento widget.
  FocusNode? textFieldcomplementoFocusNode;
  TextEditingController? textFieldcomplementoTextController;
  String? Function(BuildContext, String?)?
      textFieldcomplementoTextControllerValidator;
  // State field(s) for TextFieldreferencia widget.
  FocusNode? textFieldreferenciaFocusNode;
  TextEditingController? textFieldreferenciaTextController;
  String? Function(BuildContext, String?)?
      textFieldreferenciaTextControllerValidator;
  // Stores action output result for [Backend Call - API (atualizaendereco)] action in cadastro_cep widget.
  ApiCallResponse? apiResultadoatualizaendereco;

  @override
  void initState(BuildContext context) {
    textFieldcepTextControllerValidator = _textFieldcepTextControllerValidator;
    textFieldruaTextControllerValidator = _textFieldruaTextControllerValidator;
    textFieldbairroTextControllerValidator =
        _textFieldbairroTextControllerValidator;
    textFieldnumeroTextControllerValidator =
        _textFieldnumeroTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldcepFocusNode?.dispose();
    textFieldcepTextController?.dispose();

    textFieldruaFocusNode?.dispose();
    textFieldruaTextController?.dispose();

    textFieldbairroFocusNode?.dispose();
    textFieldbairroTextController?.dispose();

    textFieldnumeroFocusNode?.dispose();
    textFieldnumeroTextController?.dispose();

    textFieldcomplementoFocusNode?.dispose();
    textFieldcomplementoTextController?.dispose();

    textFieldreferenciaFocusNode?.dispose();
    textFieldreferenciaTextController?.dispose();
  }
}
