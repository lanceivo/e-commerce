// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CountrySelectedStruct extends BaseStruct {
  CountrySelectedStruct({
    String? flag,
    String? name,
    String? dialCode,
  })  : _flag = flag,
        _name = name,
        _dialCode = dialCode;

  // "flag" field.
  String? _flag;
  String get flag => _flag ?? '';
  set flag(String? val) => _flag = val;

  bool hasFlag() => _flag != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "dial_code" field.
  String? _dialCode;
  String get dialCode => _dialCode ?? '';
  set dialCode(String? val) => _dialCode = val;

  bool hasDialCode() => _dialCode != null;

  static CountrySelectedStruct fromMap(Map<String, dynamic> data) =>
      CountrySelectedStruct(
        flag: data['flag'] as String?,
        name: data['name'] as String?,
        dialCode: data['dial_code'] as String?,
      );

  static CountrySelectedStruct? maybeFromMap(dynamic data) => data is Map
      ? CountrySelectedStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'flag': _flag,
        'name': _name,
        'dial_code': _dialCode,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'flag': serializeParam(
          _flag,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'dial_code': serializeParam(
          _dialCode,
          ParamType.String,
        ),
      }.withoutNulls;

  static CountrySelectedStruct fromSerializableMap(Map<String, dynamic> data) =>
      CountrySelectedStruct(
        flag: deserializeParam(
          data['flag'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        dialCode: deserializeParam(
          data['dial_code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CountrySelectedStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CountrySelectedStruct &&
        flag == other.flag &&
        name == other.name &&
        dialCode == other.dialCode;
  }

  @override
  int get hashCode => const ListEquality().hash([flag, name, dialCode]);
}

CountrySelectedStruct createCountrySelectedStruct({
  String? flag,
  String? name,
  String? dialCode,
}) =>
    CountrySelectedStruct(
      flag: flag,
      name: name,
      dialCode: dialCode,
    );
