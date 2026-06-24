import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _CEP = prefs.getString('ff_CEP') ?? _CEP;
    });
    _safeInit(() {
      _email = prefs.getString('ff_email') ?? _email;
    });
    _safeInit(() {
      _cpf = prefs.getString('ff_cpf') ?? _cpf;
    });
    _safeInit(() {
      _nome = prefs.getString('ff_nome') ?? _nome;
    });
    _safeInit(() {
      _telefone = prefs.getString('ff_telefone') ?? _telefone;
    });
    _safeInit(() {
      _authToken = prefs.getString('ff_authToken') ?? _authToken;
    });
    _safeInit(() {
      _userID = prefs.getString('ff_userID') ?? _userID;
    });
    _safeInit(() {
      _clienteID = prefs.getInt('ff_clienteID') ?? _clienteID;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _CEP = '';
  String get CEP => _CEP;
  set CEP(String value) {
    _CEP = value;
    prefs.setString('ff_CEP', value);
  }

  String _logradouro = '';
  String get logradouro => _logradouro;
  set logradouro(String value) {
    _logradouro = value;
  }

  String _numero = '';
  String get numero => _numero;
  set numero(String value) {
    _numero = value;
  }

  String _email = '';
  String get email => _email;
  set email(String value) {
    _email = value;
    prefs.setString('ff_email', value);
  }

  String _cpf = '';
  String get cpf => _cpf;
  set cpf(String value) {
    _cpf = value;
    prefs.setString('ff_cpf', value);
  }

  String _nome = '';
  String get nome => _nome;
  set nome(String value) {
    _nome = value;
    prefs.setString('ff_nome', value);
  }

  String _telefone = '';
  String get telefone => _telefone;
  set telefone(String value) {
    _telefone = value;
    prefs.setString('ff_telefone', value);
  }

  String _authToken = '';
  String get authToken => _authToken;
  set authToken(String value) {
    _authToken = value;
    prefs.setString('ff_authToken', value);
  }

  List<DtCarrinhoStruct> _CarrinhoProdutos = [];
  List<DtCarrinhoStruct> get CarrinhoProdutos => _CarrinhoProdutos;
  set CarrinhoProdutos(List<DtCarrinhoStruct> value) {
    _CarrinhoProdutos = value;
  }

  void addToCarrinhoProdutos(DtCarrinhoStruct value) {
    CarrinhoProdutos.add(value);
  }

  void removeFromCarrinhoProdutos(DtCarrinhoStruct value) {
    CarrinhoProdutos.remove(value);
  }

  void removeAtIndexFromCarrinhoProdutos(int index) {
    CarrinhoProdutos.removeAt(index);
  }

  void updateCarrinhoProdutosAtIndex(
    int index,
    DtCarrinhoStruct Function(DtCarrinhoStruct) updateFn,
  ) {
    CarrinhoProdutos[index] = updateFn(_CarrinhoProdutos[index]);
  }

  void insertAtIndexInCarrinhoProdutos(int index, DtCarrinhoStruct value) {
    CarrinhoProdutos.insert(index, value);
  }

  List<DtCarrinhoStruct> _ListaMenuu = [];
  List<DtCarrinhoStruct> get ListaMenuu => _ListaMenuu;
  set ListaMenuu(List<DtCarrinhoStruct> value) {
    _ListaMenuu = value;
  }

  void addToListaMenuu(DtCarrinhoStruct value) {
    ListaMenuu.add(value);
  }

  void removeFromListaMenuu(DtCarrinhoStruct value) {
    ListaMenuu.remove(value);
  }

  void removeAtIndexFromListaMenuu(int index) {
    ListaMenuu.removeAt(index);
  }

  void updateListaMenuuAtIndex(
    int index,
    DtCarrinhoStruct Function(DtCarrinhoStruct) updateFn,
  ) {
    ListaMenuu[index] = updateFn(_ListaMenuu[index]);
  }

  void insertAtIndexInListaMenuu(int index, DtCarrinhoStruct value) {
    ListaMenuu.insert(index, value);
  }

  String _nomecartao = '';
  String get nomecartao => _nomecartao;
  set nomecartao(String value) {
    _nomecartao = value;
  }

  String _numerocartao = '';
  String get numerocartao => _numerocartao;
  set numerocartao(String value) {
    _numerocartao = value;
  }

  String _cvc = '';
  String get cvc => _cvc;
  set cvc(String value) {
    _cvc = value;
  }

  String _mesvencimento = '';
  String get mesvencimento => _mesvencimento;
  set mesvencimento(String value) {
    _mesvencimento = value;
  }

  String _anovencimento = '';
  String get anovencimento => _anovencimento;
  set anovencimento(String value) {
    _anovencimento = value;
  }

  String _userID = '';
  String get userID => _userID;
  set userID(String value) {
    _userID = value;
    prefs.setString('ff_userID', value);
  }

  int _clienteID = 0;
  int get clienteID => _clienteID;
  set clienteID(int value) {
    _clienteID = value;
    prefs.setInt('ff_clienteID', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
