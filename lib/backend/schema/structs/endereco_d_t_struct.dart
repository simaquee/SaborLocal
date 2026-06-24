// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EnderecoDTStruct extends BaseStruct {
  EnderecoDTStruct({
    String? cep,
    String? logradouro,
    String? numero,
  })  : _cep = cep,
        _logradouro = logradouro,
        _numero = numero;

  // "CEP" field.
  String? _cep;
  String get cep => _cep ?? '';
  set cep(String? val) => _cep = val;

  bool hasCep() => _cep != null;

  // "logradouro" field.
  String? _logradouro;
  String get logradouro => _logradouro ?? '';
  set logradouro(String? val) => _logradouro = val;

  bool hasLogradouro() => _logradouro != null;

  // "numero" field.
  String? _numero;
  String get numero => _numero ?? '';
  set numero(String? val) => _numero = val;

  bool hasNumero() => _numero != null;

  static EnderecoDTStruct fromMap(Map<String, dynamic> data) =>
      EnderecoDTStruct(
        cep: data['CEP'] as String?,
        logradouro: data['logradouro'] as String?,
        numero: data['numero'] as String?,
      );

  static EnderecoDTStruct? maybeFromMap(dynamic data) => data is Map
      ? EnderecoDTStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'CEP': _cep,
        'logradouro': _logradouro,
        'numero': _numero,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'CEP': serializeParam(
          _cep,
          ParamType.String,
        ),
        'logradouro': serializeParam(
          _logradouro,
          ParamType.String,
        ),
        'numero': serializeParam(
          _numero,
          ParamType.String,
        ),
      }.withoutNulls;

  static EnderecoDTStruct fromSerializableMap(Map<String, dynamic> data) =>
      EnderecoDTStruct(
        cep: deserializeParam(
          data['CEP'],
          ParamType.String,
          false,
        ),
        logradouro: deserializeParam(
          data['logradouro'],
          ParamType.String,
          false,
        ),
        numero: deserializeParam(
          data['numero'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'EnderecoDTStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EnderecoDTStruct &&
        cep == other.cep &&
        logradouro == other.logradouro &&
        numero == other.numero;
  }

  @override
  int get hashCode => const ListEquality().hash([cep, logradouro, numero]);
}

EnderecoDTStruct createEnderecoDTStruct({
  String? cep,
  String? logradouro,
  String? numero,
}) =>
    EnderecoDTStruct(
      cep: cep,
      logradouro: logradouro,
      numero: numero,
    );
