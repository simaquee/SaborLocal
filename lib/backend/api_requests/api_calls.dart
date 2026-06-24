import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class ConCepCall {
  static Future<ApiCallResponse> call({
    String? cep = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'conCep',
      apiUrl: 'http://viacep.com.br/ws/${cep}/json/',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? rua(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.logradouro''',
      ));
  static String? bairro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.bairro''',
      ));
  static String? cidade(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.localidade''',
      ));
  static String? uf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uf''',
      ));
}

class SignupCall {
  static Future<ApiCallResponse> call({
    String? name = '',
    String? email = '',
    String? password = '',
    String? cpf = '',
    String? telefone = '',
  }) async {
    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(name)}",
  "email": "${escapeStringForJson(email)}",
  "password": "${escapeStringForJson(password)}",
  "cpf": "${escapeStringForJson(cpf)}",
  "telefone": "${escapeStringForJson(telefone)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'signup',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:qta2PjeF/auth/signup',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? idusuario(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_id''',
      ));
}

class VerifyOtpCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? otpInput = '',
  }) async {
    final ffApiRequestBody = '''
{
"email": "${escapeStringForJson(email)}",
  "otp_input": "${escapeStringForJson(otpInput)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Verify Otp',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:qta2PjeF/verify_otp',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? tokenacesso(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
  static int? verifyId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user''',
      ));
  static int? cliID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.clie''',
      ));
}

class ListaMenuCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'ListaMenu',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:vXOkXuU3/produto',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? nome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nome''',
      ));
  static String? descricao(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.descricao''',
      ));
  static int? estoqueMaximo(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.qtd_disp''',
      ));
  static String? image(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.url_imagem''',
      ));
  static double? preco(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.preco''',
      ));
  static bool? categoria(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.categoria''',
      ));
}

class LoginApiCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": "${escapeStringForJson(email)}",
  "password": "${escapeStringForJson(password)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'LoginApi',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:qta2PjeF/auth/login1',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? token(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
  static String? nome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nome''',
      ));
  static int? userID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
  static String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.email''',
      ));
  static String? celular(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.celular''',
      ));
  static String? cpf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.CPF''',
      ));
  static int? clienteID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.Cli''',
      ));
}

class CadastroAsaasCall {
  static Future<ApiCallResponse> call({
    String? nome = '',
    String? cpfCnpj = '',
    String? email = '',
    String? telefone = '',
  }) async {
    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(nome)}",
  "cpfCnpj": "${escapeStringForJson(cpfCnpj)}",
  "email": "${escapeStringForJson(email)}",
  "phone": "${escapeStringForJson(telefone)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'CadastroAsaas',
      apiUrl: 'https://api-sandbox.asaas.com/v3/customers',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ListaPratoCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'ListaPrato',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:vXOkXuU3/produto_prato',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? nome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nome''',
      ));
  static String? descricao(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.descricao''',
      ));
  static int? estoqueMaximo(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.qtd_disp''',
      ));
  static String? image(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.url_imagem''',
      ));
  static int? preco(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.preco''',
      ));
  static String? categoria(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.categoria''',
      ));
}

class ListaBebidaCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'ListaBebida',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:vXOkXuU3/produto_bebida',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? nome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nome''',
      ));
  static String? descricao(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.descricao''',
      ));
  static int? estoqueMaximo(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.qtd_disp''',
      ));
  static String? image(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.url_imagem''',
      ));
  static int? preco(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.preco''',
      ));
  static String? categoria(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.categoria''',
      ));
}

class BuscaprodutoCall {
  static Future<ApiCallResponse> call({
    String? varPesquisa = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Buscaproduto',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:vXOkXuU3/produto_Busca',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'input': varPesquisa,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? nome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nome''',
      ));
  static String? descricao(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.descricao''',
      ));
  static int? estoqueMaximo(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.qtd_disp''',
      ));
  static String? image(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.url_imagem''',
      ));
  static int? preco(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.preco''',
      ));
  static List? result(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
}

class EnviarCobrancaAsaasCall {
  static Future<ApiCallResponse> call({
    String? clienteIdAsaas = '',
    String? valor = '',
    String? vencimento = '',
  }) async {
    final ffApiRequestBody = '''
{
  "billingType": "CREDIT_CARD",
  "customer": "${escapeStringForJson(clienteIdAsaas)}",
  "value": "${escapeStringForJson(valor)}",
  "dueDate": "${escapeStringForJson(vencimento)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'EnviarCobrancaAsaas',
      apiUrl: 'https://api-sandbox.asaas.com/v3/payments',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'content-type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SalvaEnderecoCall {
  static Future<ApiCallResponse> call({
    String? logradouro = '',
    String? numero = '',
    String? complemento = '',
    String? bairro = '',
    String? referencia = '',
    String? cep = '',
    int? clienteId,
  }) async {
    final ffApiRequestBody = '''
{
  "logradouro": "${escapeStringForJson(logradouro)}",
  "numero": "${escapeStringForJson(numero)}",
  "complemento": "${escapeStringForJson(complemento)}",
  "bairro": "${escapeStringForJson(bairro)}",
  "referencia": "${escapeStringForJson(referencia)}",
  "cep": "${escapeStringForJson(cep)}",
  "cidade": "",
  "estado": "",
  "padrao": false,
  "cliente_id": ${clienteId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SalvaEndereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:3TkLUGPd/SalvaEndereco',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class IdasaasCall {
  static Future<ApiCallResponse> call({
    String? idAsaas = '2',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'idasaas',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:4FfLLldT/teste_cliente',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'idAsaas': "2",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? idAsaas(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.codigoclienteassas''',
      ));
}

class TokenCartaoCall {
  static Future<ApiCallResponse> call({
    String? nomeCartao = '',
    String? numeroCartao = '',
    String? vencMes = '',
    String? vencAno = '',
    String? cvv = '',
    String? nome = '',
    String? email = '',
    String? cpf = '',
    String? cep = '',
    String? numeroCEP = '',
    String? telefone = '',
    String? ip = '',
    String? idClienteAsaas = '',
  }) async {
    final ffApiRequestBody = '''
{
  "creditCard": {
    "holderName": "${escapeStringForJson(nomeCartao)}",
    "number": "${escapeStringForJson(numeroCartao)}",
    "expiryMonth": "${escapeStringForJson(vencMes)}",
    "expiryYear": "${escapeStringForJson(vencAno)}",
    "ccv": "${escapeStringForJson(cvv)}"
  },
  "creditCardHolderInfo": {
    "name": "${escapeStringForJson(nome)}",
    "email": "${escapeStringForJson(email)}",
    "cpfCnpj": "${escapeStringForJson(cpf)}",
    "postalCode": "${escapeStringForJson(cep)}",
    "addressNumber": "${escapeStringForJson(numeroCEP)}",
    "phone": "${escapeStringForJson(telefone)}"
  },
  "remoteIp": "${escapeStringForJson(ip)}",
  "customer": "${escapeStringForJson(idClienteAsaas)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'TokenCartao',
      apiUrl: 'https://api-sandbox.asaas.com/v3/creditCard/tokenizeCreditCard',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'content-type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? tokenCartao(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.creditCardToken''',
      ));
}

class AsaasIDcomXanoCall {
  static Future<ApiCallResponse> call({
    String? userid = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'asaasIDcomXano',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:3TkLUGPd/AsaasId',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'userid': userid,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? asaasID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$''',
      ));
}

class BuscarEnderecoCall {
  static Future<ApiCallResponse> call({
    String? idUser = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'BuscarEndereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:YP8r7XeJ/endereco01',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'idUser': idUser,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? numero(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].numero''',
      ));
  static String? rua(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].logradouro''',
      ));
}

class TokenAsaasXanoCall {
  static Future<ApiCallResponse> call({
    String? tokendoasaas = '',
    int? clienteId,
    String? userId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "token": "${escapeStringForJson(tokendoasaas)}",
  "cliente_id": ${clienteId},
  "user_id": "${escapeStringForJson(userId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'TokenAsaasXano',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:3TkLUGPd/TokenCartao',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class LinkPagamentoAsaasCall {
  static Future<ApiCallResponse> call({
    String? nome = '',
    String? formaPagamentoPermitido = '',
    String? tipoCobranca = '',
    int? valor,
  }) async {
    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(nome)}",
  "billingType": "${escapeStringForJson(formaPagamentoPermitido)}",
  "chargeType": "${escapeStringForJson(tipoCobranca)}",
  "value": ${valor}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'LinkPagamentoAsaas',
      apiUrl: 'https://api-sandbox.asaas.com/v3/paymentLinks',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'content-type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AtualizaenderecoCall {
  static Future<ApiCallResponse> call({
    int? clienteId,
    String? logradouro = '',
    String? numero = '',
    String? cep = '',
    int? enderecoId = 23,
  }) async {
    final ffApiRequestBody = '''
{
  "cliente_id": ${clienteId},
  "logradouro": "${escapeStringForJson(logradouro)}",
  "numero": "${escapeStringForJson(numero)}",
  "complemento": "",
  "referencia": "",
  "cep": "${escapeStringForJson(cep)}",
  "cidade": "",
  "estado": "",
  "padrao": false,
  "endereco01_id": ${enderecoId},
  "bairro": ""
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'atualizaendereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:3TkLUGPd/atualizaEndereco',
      callType: ApiCallType.PATCH,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
