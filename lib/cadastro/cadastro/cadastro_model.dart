import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'cadastro_widget.dart' show CadastroWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CadastroModel extends FlutterFlowModel<CadastroWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for CadastroNome widget.
  FocusNode? cadastroNomeFocusNode;
  TextEditingController? cadastroNomeTextController;
  String? Function(BuildContext, String?)? cadastroNomeTextControllerValidator;
  String? _cadastroNomeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 6) {
      return 'Insira seu nome completo.';
    }

    return null;
  }

  // State field(s) for CadastroEmail widget.
  FocusNode? cadastroEmailFocusNode;
  TextEditingController? cadastroEmailTextController;
  String? Function(BuildContext, String?)? cadastroEmailTextControllerValidator;
  String? _cadastroEmailTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'E-mail inválido.';
    }
    return null;
  }

  // State field(s) for CPF widget.
  FocusNode? cpfFocusNode;
  TextEditingController? cpfTextController;
  String? Function(BuildContext, String?)? cpfTextControllerValidator;
  String? _cpfTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 11) {
      return 'CPF inválido.';
    }

    return null;
  }

  // State field(s) for Telefone widget.
  FocusNode? telefoneFocusNode;
  TextEditingController? telefoneTextController;
  String? Function(BuildContext, String?)? telefoneTextControllerValidator;
  String? _telefoneTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 11) {
      return 'Ex:00123456789';
    }
    if (val.length > 11) {
      return 'Ex:0 123456789';
    }

    return null;
  }

  // State field(s) for Senha widget.
  FocusNode? senhaFocusNode;
  TextEditingController? senhaTextController;
  late bool senhaVisibility;
  String? Function(BuildContext, String?)? senhaTextControllerValidator;
  String? _senhaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 6) {
      return 'Obrigatório um mínimo de 6 dígitos.';
    }

    return null;
  }

  // State field(s) for CSenha widget.
  FocusNode? cSenhaFocusNode;
  TextEditingController? cSenhaTextController;
  late bool cSenhaVisibility;
  String? Function(BuildContext, String?)? cSenhaTextControllerValidator;
  String? _cSenhaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 6) {
      return 'Verifique se as senhas coincidem.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (signup)] action in solicitarcadastro widget.
  ApiCallResponse? apiResultv01;
  // Stores action output result for [Backend Call - API (CadastroAsaas)] action in solicitarcadastro widget.
  ApiCallResponse? apiResultu1a;

  @override
  void initState(BuildContext context) {
    cadastroNomeTextControllerValidator = _cadastroNomeTextControllerValidator;
    cadastroEmailTextControllerValidator =
        _cadastroEmailTextControllerValidator;
    cpfTextControllerValidator = _cpfTextControllerValidator;
    telefoneTextControllerValidator = _telefoneTextControllerValidator;
    senhaVisibility = false;
    senhaTextControllerValidator = _senhaTextControllerValidator;
    cSenhaVisibility = false;
    cSenhaTextControllerValidator = _cSenhaTextControllerValidator;
  }

  @override
  void dispose() {
    cadastroNomeFocusNode?.dispose();
    cadastroNomeTextController?.dispose();

    cadastroEmailFocusNode?.dispose();
    cadastroEmailTextController?.dispose();

    cpfFocusNode?.dispose();
    cpfTextController?.dispose();

    telefoneFocusNode?.dispose();
    telefoneTextController?.dispose();

    senhaFocusNode?.dispose();
    senhaTextController?.dispose();

    cSenhaFocusNode?.dispose();
    cSenhaTextController?.dispose();
  }
}
