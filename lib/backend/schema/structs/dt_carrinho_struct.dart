// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DtCarrinhoStruct extends BaseStruct {
  DtCarrinhoStruct({
    /// Nome do Produto
    ///
    String? nome,

    /// preço do produto
    double? preco,
    String? image,
    int? quantidade,
    String? descricao,
    bool? categoria,

    /// estoque
    int? estoqueMaximo,
  })  : _nome = nome,
        _preco = preco,
        _image = image,
        _quantidade = quantidade,
        _descricao = descricao,
        _categoria = categoria,
        _estoqueMaximo = estoqueMaximo;

  // "Nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "preco" field.
  double? _preco;
  double get preco => _preco ?? 0.0;
  set preco(double? val) => _preco = val;

  void incrementPreco(double amount) => preco = preco + amount;

  bool hasPreco() => _preco != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "Quantidade" field.
  int? _quantidade;
  int get quantidade => _quantidade ?? 0;
  set quantidade(int? val) => _quantidade = val;

  void incrementQuantidade(int amount) => quantidade = quantidade + amount;

  bool hasQuantidade() => _quantidade != null;

  // "Descricao" field.
  String? _descricao;
  String get descricao => _descricao ?? '';
  set descricao(String? val) => _descricao = val;

  bool hasDescricao() => _descricao != null;

  // "Categoria" field.
  bool? _categoria;
  bool get categoria => _categoria ?? false;
  set categoria(bool? val) => _categoria = val;

  bool hasCategoria() => _categoria != null;

  // "estoqueMaximo" field.
  int? _estoqueMaximo;
  int get estoqueMaximo => _estoqueMaximo ?? 0;
  set estoqueMaximo(int? val) => _estoqueMaximo = val;

  void incrementEstoqueMaximo(int amount) =>
      estoqueMaximo = estoqueMaximo + amount;

  bool hasEstoqueMaximo() => _estoqueMaximo != null;

  static DtCarrinhoStruct fromMap(Map<String, dynamic> data) =>
      DtCarrinhoStruct(
        nome: data['Nome'] as String?,
        preco: castToType<double>(data['preco']),
        image: data['image'] as String?,
        quantidade: castToType<int>(data['Quantidade']),
        descricao: data['Descricao'] as String?,
        categoria: data['Categoria'] as bool?,
        estoqueMaximo: castToType<int>(data['estoqueMaximo']),
      );

  static DtCarrinhoStruct? maybeFromMap(dynamic data) => data is Map
      ? DtCarrinhoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Nome': _nome,
        'preco': _preco,
        'image': _image,
        'Quantidade': _quantidade,
        'Descricao': _descricao,
        'Categoria': _categoria,
        'estoqueMaximo': _estoqueMaximo,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'preco': serializeParam(
          _preco,
          ParamType.double,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'Quantidade': serializeParam(
          _quantidade,
          ParamType.int,
        ),
        'Descricao': serializeParam(
          _descricao,
          ParamType.String,
        ),
        'Categoria': serializeParam(
          _categoria,
          ParamType.bool,
        ),
        'estoqueMaximo': serializeParam(
          _estoqueMaximo,
          ParamType.int,
        ),
      }.withoutNulls;

  static DtCarrinhoStruct fromSerializableMap(Map<String, dynamic> data) =>
      DtCarrinhoStruct(
        nome: deserializeParam(
          data['Nome'],
          ParamType.String,
          false,
        ),
        preco: deserializeParam(
          data['preco'],
          ParamType.double,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        quantidade: deserializeParam(
          data['Quantidade'],
          ParamType.int,
          false,
        ),
        descricao: deserializeParam(
          data['Descricao'],
          ParamType.String,
          false,
        ),
        categoria: deserializeParam(
          data['Categoria'],
          ParamType.bool,
          false,
        ),
        estoqueMaximo: deserializeParam(
          data['estoqueMaximo'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'DtCarrinhoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DtCarrinhoStruct &&
        nome == other.nome &&
        preco == other.preco &&
        image == other.image &&
        quantidade == other.quantidade &&
        descricao == other.descricao &&
        categoria == other.categoria &&
        estoqueMaximo == other.estoqueMaximo;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [nome, preco, image, quantidade, descricao, categoria, estoqueMaximo]);
}

DtCarrinhoStruct createDtCarrinhoStruct({
  String? nome,
  double? preco,
  String? image,
  int? quantidade,
  String? descricao,
  bool? categoria,
  int? estoqueMaximo,
}) =>
    DtCarrinhoStruct(
      nome: nome,
      preco: preco,
      image: image,
      quantidade: quantidade,
      descricao: descricao,
      categoria: categoria,
      estoqueMaximo: estoqueMaximo,
    );
