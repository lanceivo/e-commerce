import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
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
      if (prefs.containsKey('ff_selectedCountry')) {
        try {
          final serializedData = prefs.getString('ff_selectedCountry') ?? '{}';
          _selectedCountry = CountrySelectedStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  CountrySelectedStruct _selectedCountry = CountrySelectedStruct();
  CountrySelectedStruct get selectedCountry => _selectedCountry;
  set selectedCountry(CountrySelectedStruct value) {
    _selectedCountry = value;
    prefs.setString('ff_selectedCountry', value.serialize());
  }

  void updateSelectedCountryStruct(Function(CountrySelectedStruct) updateFn) {
    updateFn(_selectedCountry);
    prefs.setString('ff_selectedCountry', _selectedCountry.serialize());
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
