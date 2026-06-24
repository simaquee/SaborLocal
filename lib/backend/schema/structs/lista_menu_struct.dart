// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ListaMenuStruct extends BaseStruct {
  ListaMenuStruct({
    double? preco,
  }) : _preco = preco;

  // "preco" field.
  double? _preco;
  double get preco => _preco ?? 0.0;
  set preco(double? val) => _preco = val;

  void incrementPreco(double amount) => preco = preco + amount;

  bool hasPreco() => _preco != null;

  static ListaMenuStruct fromMap(Map<String, dynamic> data) => ListaMenuStruct(
        preco: castToType<double>(data['preco']),
      );

  static ListaMenuStruct? maybeFromMap(dynamic data) => data is Map
      ? ListaMenuStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'preco': _preco,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'preco': serializeParam(
          _preco,
          ParamType.double,
        ),
      }.withoutNulls;

  static ListaMenuStruct fromSerializableMap(Map<String, dynamic> data) =>
      ListaMenuStruct(
        preco: deserializeParam(
          data['preco'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'ListaMenuStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ListaMenuStruct && preco == other.preco;
  }

  @override
  int get hashCode => const ListEquality().hash([preco]);
}

ListaMenuStruct createListaMenuStruct({
  double? preco,
}) =>
    ListaMenuStruct(
      preco: preco,
    );
