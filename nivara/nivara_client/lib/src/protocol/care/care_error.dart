/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CareError
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  CareError._({required this.code});

  factory CareError({required String code}) = _CareErrorImpl;

  factory CareError.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareError(code: jsonSerialization['code'] as String);
  }

  String code;

  /// Returns a shallow copy of this [CareError]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareError copyWith({String? code});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareError',
      'code': code,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareError',
      'code': code,
    };
  }

  @override
  String toString() {
    return 'CareError(code: $code)';
  }
}

class _CareErrorImpl extends CareError {
  _CareErrorImpl({required String code}) : super._(code: code);

  /// Returns a shallow copy of this [CareError]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareError copyWith({String? code}) {
    return CareError(code: code ?? this.code);
  }
}
