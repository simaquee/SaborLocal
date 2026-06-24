import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'pagamento_widget.dart' show PagamentoWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

class PagamentoModel extends FlutterFlowModel<PagamentoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for NumeroCartao widget.
  FocusNode? numeroCartaoFocusNode;
  TextEditingController? numeroCartaoTextController;
  late MaskTextInputFormatter numeroCartaoMask;
  String? Function(BuildContext, String?)? numeroCartaoTextControllerValidator;
  String? _numeroCartaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 16) {
      return 'Obrigatório.';
    }

    return null;
  }

  // State field(s) for mesvencimento widget.
  FocusNode? mesvencimentoFocusNode;
  TextEditingController? mesvencimentoTextController;
  late MaskTextInputFormatter mesvencimentoMask;
  String? Function(BuildContext, String?)? mesvencimentoTextControllerValidator;
  String? _mesvencimentoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 2) {
      return 'Obrigatório.';
    }

    return null;
  }

  // State field(s) for anovencimento widget.
  FocusNode? anovencimentoFocusNode;
  TextEditingController? anovencimentoTextController;
  late MaskTextInputFormatter anovencimentoMask;
  String? Function(BuildContext, String?)? anovencimentoTextControllerValidator;
  String? _anovencimentoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 2) {
      return 'Obrigatório.';
    }

    return null;
  }

  // State field(s) for CodigoSeguranca widget.
  FocusNode? codigoSegurancaFocusNode;
  TextEditingController? codigoSegurancaTextController;
  late MaskTextInputFormatter codigoSegurancaMask;
  String? Function(BuildContext, String?)?
      codigoSegurancaTextControllerValidator;
  String? _codigoSegurancaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 3) {
      return 'Obrigatório.';
    }

    return null;
  }

  // State field(s) for CartaoNome widget.
  FocusNode? cartaoNomeFocusNode;
  TextEditingController? cartaoNomeTextController;
  String? Function(BuildContext, String?)? cartaoNomeTextControllerValidator;
  String? _cartaoNomeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Obrigatório.';
    }

    if (val.length < 6) {
      return 'Obrigatório.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (asaasIDcomXano)] action in Button widget.
  ApiCallResponse? apiResultadoasaasid;
  // Stores action output result for [Backend Call - API (TokenCartao)] action in Button widget.
  ApiCallResponse? apiResultadotokencartao;
  // Stores action output result for [Backend Call - API (EnviarCobrancaAsaas)] action in Button widget.
  ApiCallResponse? apiResultadoenviacobranca;
  // Stores action output result for [Backend Call - API (TokenAsaasXano)] action in Button widget.
  ApiCallResponse? apiResultadocartaotokenizado;

  @override
  void initState(BuildContext context) {
    numeroCartaoTextControllerValidator = _numeroCartaoTextControllerValidator;
    mesvencimentoTextControllerValidator =
        _mesvencimentoTextControllerValidator;
    anovencimentoTextControllerValidator =
        _anovencimentoTextControllerValidator;
    codigoSegurancaTextControllerValidator =
        _codigoSegurancaTextControllerValidator;
    cartaoNomeTextControllerValidator = _cartaoNomeTextControllerValidator;
  }

  @override
  void dispose() {
    numeroCartaoFocusNode?.dispose();
    numeroCartaoTextController?.dispose();

    mesvencimentoFocusNode?.dispose();
    mesvencimentoTextController?.dispose();

    anovencimentoFocusNode?.dispose();
    anovencimentoTextController?.dispose();

    codigoSegurancaFocusNode?.dispose();
    codigoSegurancaTextController?.dispose();

    cartaoNomeFocusNode?.dispose();
    cartaoNomeTextController?.dispose();
  }
}
