/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:nivara_client/src/protocol/care/book_entry.dart' as _i1ejqh37;
import 'package:nivara_client/src/protocol/care/care_grant.dart' as _iyt3xhh8;
import 'package:nivara_client/src/protocol/care/care_notice.dart' as _imgcyewj;
import 'package:nivara_client/src/protocol/care/care_profile.dart' as _i4nf76x3;
import 'package:nivara_client/src/protocol/care/care_score.dart' as _il57p521;
import 'package:nivara_client/src/protocol/care/decision.dart' as _i1owtloq;
import 'package:nivara_client/src/protocol/care/device_info.dart' as _ixi8zk85;
import 'package:nivara_client/src/protocol/care/difficulty.dart' as _i7pldxby;
import 'package:nivara_client/src/protocol/care/patient_memory.dart'
    as _ibdys975;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'care/book_entry.dart' as _i503ml2c;
import 'care/care_device.dart' as _io7y7avm;
import 'care/care_error.dart' as _irwi3nuj;
import 'care/care_grant.dart' as _i77n62hw;
import 'care/care_notice.dart' as _iqswazxf;
import 'care/care_photo.dart' as _icud0itx;
import 'care/care_profile.dart' as _ixget6ch;
import 'care/care_score.dart' as _idt60dcy;
import 'care/decision.dart' as _ij2jxwt6;
import 'care/device_info.dart' as _ihvh5c6k;
import 'care/difficulty.dart' as _i35vfplt;
import 'care/patient_memory.dart' as _icjvpd2f;
import 'care/play_view.dart' as _i0rufr1u;
import 'care/review_item.dart' as _ib8qttyz;
import 'care/story_draft.dart' as _i7hd3p2i;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'care/book_entry.dart';
export 'care/care_device.dart';
export 'care/care_error.dart';
export 'care/care_grant.dart';
export 'care/care_notice.dart';
export 'care/care_photo.dart';
export 'care/care_profile.dart';
export 'care/care_score.dart';
export 'care/decision.dart';
export 'care/device_info.dart';
export 'care/difficulty.dart';
export 'care/patient_memory.dart';
export 'care/play_view.dart';
export 'care/review_item.dart';
export 'care/story_draft.dart';
export 'greetings/greeting.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i503ml2c.BookEntry>,
          _isc.getType<_io7y7avm.CareDevice>,
          _isc.getType<_irwi3nuj.CareError>,
          _isc.getType<_i77n62hw.CareGrant>,
          _isc.getType<_iqswazxf.CareNotice>,
          _isc.getType<_icud0itx.CarePhoto>,
          _isc.getType<_ixget6ch.CareProfile>,
          _isc.getType<_idt60dcy.CareScore>,
          _isc.getType<_ij2jxwt6.Decision>,
          _isc.getType<_ihvh5c6k.DeviceInfo>,
          _isc.getType<_i35vfplt.Difficulty>,
          _isc.getType<_icjvpd2f.PatientMemory>,
          _isc.getType<_i0rufr1u.PlayView>,
          _isc.getType<_ib8qttyz.ReviewItem>,
          _isc.getType<_i7hd3p2i.StoryDraft>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i503ml2c.BookEntry?>,
          _isc.getType<_io7y7avm.CareDevice?>,
          _isc.getType<_irwi3nuj.CareError?>,
          _isc.getType<_i77n62hw.CareGrant?>,
          _isc.getType<_iqswazxf.CareNotice?>,
          _isc.getType<_icud0itx.CarePhoto?>,
          _isc.getType<_ixget6ch.CareProfile?>,
          _isc.getType<_idt60dcy.CareScore?>,
          _isc.getType<_ij2jxwt6.Decision?>,
          _isc.getType<_ihvh5c6k.DeviceInfo?>,
          _isc.getType<_i35vfplt.Difficulty?>,
          _isc.getType<_icjvpd2f.PatientMemory?>,
          _isc.getType<_i0rufr1u.PlayView?>,
          _isc.getType<_ib8qttyz.ReviewItem?>,
          _isc.getType<_i7hd3p2i.StoryDraft?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<String>>,
          _isc.getType<List<int>>,
          _isc.getType<List<String>?>,
          _isc.getType<Map<String, String>>,
          _isc.getType<List<_ib8qttyz.ReviewItem>>,
          _isc.getType<List<_i4nf76x3.CareProfile>>,
          _isc.getType<List<_iyt3xhh8.CareGrant>>,
          _isc.getType<List<_i1ejqh37.BookEntry>>,
          _isc.getType<List<_i1owtloq.Decision>>,
          _isc.getType<List<_ixi8zk85.DeviceInfo>>,
          _isc.getType<List<_imgcyewj.CareNotice>>,
          _isc.getType<List<_il57p521.CareScore>>,
          _isc.getType<List<_ibdys975.PatientMemory>>,
          _isc.getType<List<_i7pldxby.Difficulty>>,
          _isc.getType<List<int>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'BookEntry',
          'CareDevice',
          'CareError',
          'CareGrant',
          'CareNotice',
          'CarePhoto',
          'CareProfile',
          'CareScore',
          'Decision',
          'DeviceInfo',
          'Difficulty',
          'PatientMemory',
          'PlayView',
          'ReviewItem',
          'StoryDraft',
          'Greeting',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i503ml2c.BookEntry) {
      return _i503ml2c.BookEntry.fromJson(data) as T;
    }
    if (t == _io7y7avm.CareDevice) {
      return _io7y7avm.CareDevice.fromJson(data) as T;
    }
    if (t == _irwi3nuj.CareError) {
      return _irwi3nuj.CareError.fromJson(data) as T;
    }
    if (t == _i77n62hw.CareGrant) {
      return _i77n62hw.CareGrant.fromJson(data) as T;
    }
    if (t == _iqswazxf.CareNotice) {
      return _iqswazxf.CareNotice.fromJson(data) as T;
    }
    if (t == _icud0itx.CarePhoto) {
      return _icud0itx.CarePhoto.fromJson(data) as T;
    }
    if (t == _ixget6ch.CareProfile) {
      return _ixget6ch.CareProfile.fromJson(data) as T;
    }
    if (t == _idt60dcy.CareScore) {
      return _idt60dcy.CareScore.fromJson(data) as T;
    }
    if (t == _ij2jxwt6.Decision) {
      return _ij2jxwt6.Decision.fromJson(data) as T;
    }
    if (t == _ihvh5c6k.DeviceInfo) {
      return _ihvh5c6k.DeviceInfo.fromJson(data) as T;
    }
    if (t == _i35vfplt.Difficulty) {
      return _i35vfplt.Difficulty.fromJson(data) as T;
    }
    if (t == _icjvpd2f.PatientMemory) {
      return _icjvpd2f.PatientMemory.fromJson(data) as T;
    }
    if (t == _i0rufr1u.PlayView) {
      return _i0rufr1u.PlayView.fromJson(data) as T;
    }
    if (t == _ib8qttyz.ReviewItem) {
      return _ib8qttyz.ReviewItem.fromJson(data) as T;
    }
    if (t == _i7hd3p2i.StoryDraft) {
      return _i7hd3p2i.StoryDraft.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_i503ml2c.BookEntry?>()) {
      return (data != null ? _i503ml2c.BookEntry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_io7y7avm.CareDevice?>()) {
      return (data != null ? _io7y7avm.CareDevice.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irwi3nuj.CareError?>()) {
      return (data != null ? _irwi3nuj.CareError.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i77n62hw.CareGrant?>()) {
      return (data != null ? _i77n62hw.CareGrant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqswazxf.CareNotice?>()) {
      return (data != null ? _iqswazxf.CareNotice.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icud0itx.CarePhoto?>()) {
      return (data != null ? _icud0itx.CarePhoto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixget6ch.CareProfile?>()) {
      return (data != null ? _ixget6ch.CareProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idt60dcy.CareScore?>()) {
      return (data != null ? _idt60dcy.CareScore.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ij2jxwt6.Decision?>()) {
      return (data != null ? _ij2jxwt6.Decision.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihvh5c6k.DeviceInfo?>()) {
      return (data != null ? _ihvh5c6k.DeviceInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i35vfplt.Difficulty?>()) {
      return (data != null ? _i35vfplt.Difficulty.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icjvpd2f.PatientMemory?>()) {
      return (data != null ? _icjvpd2f.PatientMemory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0rufr1u.PlayView?>()) {
      return (data != null ? _i0rufr1u.PlayView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ib8qttyz.ReviewItem?>()) {
      return (data != null ? _ib8qttyz.ReviewItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7hd3p2i.StoryDraft?>()) {
      return (data != null ? _i7hd3p2i.StoryDraft.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_ib8qttyz.ReviewItem>) {
      return (data as List)
              .map((e) => deserialize<_ib8qttyz.ReviewItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i4nf76x3.CareProfile>) {
      return (data as List)
              .map((e) => deserialize<_i4nf76x3.CareProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_iyt3xhh8.CareGrant>) {
      return (data as List)
              .map((e) => deserialize<_iyt3xhh8.CareGrant>(e))
              .toList()
          as T;
    }
    if (t == List<_i1ejqh37.BookEntry>) {
      return (data as List)
              .map((e) => deserialize<_i1ejqh37.BookEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i1owtloq.Decision>) {
      return (data as List)
              .map((e) => deserialize<_i1owtloq.Decision>(e))
              .toList()
          as T;
    }
    if (t == List<_ixi8zk85.DeviceInfo>) {
      return (data as List)
              .map((e) => deserialize<_ixi8zk85.DeviceInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_imgcyewj.CareNotice>) {
      return (data as List)
              .map((e) => deserialize<_imgcyewj.CareNotice>(e))
              .toList()
          as T;
    }
    if (t == List<_il57p521.CareScore>) {
      return (data as List)
              .map((e) => deserialize<_il57p521.CareScore>(e))
              .toList()
          as T;
    }
    if (t == List<_ibdys975.PatientMemory>) {
      return (data as List)
              .map((e) => deserialize<_ibdys975.PatientMemory>(e))
              .toList()
          as T;
    }
    if (t == List<_i7pldxby.Difficulty>) {
      return (data as List)
              .map((e) => deserialize<_i7pldxby.Difficulty>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i503ml2c.BookEntry => 'BookEntry',
      _io7y7avm.CareDevice => 'CareDevice',
      _irwi3nuj.CareError => 'CareError',
      _i77n62hw.CareGrant => 'CareGrant',
      _iqswazxf.CareNotice => 'CareNotice',
      _icud0itx.CarePhoto => 'CarePhoto',
      _ixget6ch.CareProfile => 'CareProfile',
      _idt60dcy.CareScore => 'CareScore',
      _ij2jxwt6.Decision => 'Decision',
      _ihvh5c6k.DeviceInfo => 'DeviceInfo',
      _i35vfplt.Difficulty => 'Difficulty',
      _icjvpd2f.PatientMemory => 'PatientMemory',
      _i0rufr1u.PlayView => 'PlayView',
      _ib8qttyz.ReviewItem => 'ReviewItem',
      _i7hd3p2i.StoryDraft => 'StoryDraft',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('nivara.', '');
    }

    switch (data) {
      case _i503ml2c.BookEntry():
        return 'BookEntry';
      case _io7y7avm.CareDevice():
        return 'CareDevice';
      case _irwi3nuj.CareError():
        return 'CareError';
      case _i77n62hw.CareGrant():
        return 'CareGrant';
      case _iqswazxf.CareNotice():
        return 'CareNotice';
      case _icud0itx.CarePhoto():
        return 'CarePhoto';
      case _ixget6ch.CareProfile():
        return 'CareProfile';
      case _idt60dcy.CareScore():
        return 'CareScore';
      case _ij2jxwt6.Decision():
        return 'Decision';
      case _ihvh5c6k.DeviceInfo():
        return 'DeviceInfo';
      case _i35vfplt.Difficulty():
        return 'Difficulty';
      case _icjvpd2f.PatientMemory():
        return 'PatientMemory';
      case _i0rufr1u.PlayView():
        return 'PlayView';
      case _ib8qttyz.ReviewItem():
        return 'ReviewItem';
      case _i7hd3p2i.StoryDraft():
        return 'StoryDraft';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'BookEntry') {
      return deserialize<_i503ml2c.BookEntry>(data['data']);
    }
    if (dataClassName == 'CareDevice') {
      return deserialize<_io7y7avm.CareDevice>(data['data']);
    }
    if (dataClassName == 'CareError') {
      return deserialize<_irwi3nuj.CareError>(data['data']);
    }
    if (dataClassName == 'CareGrant') {
      return deserialize<_i77n62hw.CareGrant>(data['data']);
    }
    if (dataClassName == 'CareNotice') {
      return deserialize<_iqswazxf.CareNotice>(data['data']);
    }
    if (dataClassName == 'CarePhoto') {
      return deserialize<_icud0itx.CarePhoto>(data['data']);
    }
    if (dataClassName == 'CareProfile') {
      return deserialize<_ixget6ch.CareProfile>(data['data']);
    }
    if (dataClassName == 'CareScore') {
      return deserialize<_idt60dcy.CareScore>(data['data']);
    }
    if (dataClassName == 'Decision') {
      return deserialize<_ij2jxwt6.Decision>(data['data']);
    }
    if (dataClassName == 'DeviceInfo') {
      return deserialize<_ihvh5c6k.DeviceInfo>(data['data']);
    }
    if (dataClassName == 'Difficulty') {
      return deserialize<_i35vfplt.Difficulty>(data['data']);
    }
    if (dataClassName == 'PatientMemory') {
      return deserialize<_icjvpd2f.PatientMemory>(data['data']);
    }
    if (dataClassName == 'PlayView') {
      return deserialize<_i0rufr1u.PlayView>(data['data']);
    }
    if (dataClassName == 'ReviewItem') {
      return deserialize<_ib8qttyz.ReviewItem>(data['data']);
    }
    if (dataClassName == 'StoryDraft') {
      return deserialize<_i7hd3p2i.StoryDraft>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('nivara', this);
    _iacc.Protocol().registerHostProtocol('nivara', this);
  }

  @override
  String getModuleName() => 'nivara';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
