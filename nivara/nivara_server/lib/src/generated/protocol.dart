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
import 'package:nivara_server/src/generated/care/book_entry.dart' as _iyvxyufh;
import 'package:nivara_server/src/generated/care/care_grant.dart' as _iorwocpo;
import 'package:nivara_server/src/generated/care/care_notice.dart' as _idsajg2t;
import 'package:nivara_server/src/generated/care/care_profile.dart'
    as _i9ikz85a;
import 'package:nivara_server/src/generated/care/care_score.dart' as _id5qogjc;
import 'package:nivara_server/src/generated/care/decision.dart' as _i94pno4b;
import 'package:nivara_server/src/generated/care/device_info.dart' as _imxlgoqs;
import 'package:nivara_server/src/generated/care/difficulty.dart' as _i839823x;
import 'package:nivara_server/src/generated/care/patient_memory.dart'
    as _iunf103y;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i503ml2c.BookEntry>,
          _is.getType<_io7y7avm.CareDevice>,
          _is.getType<_irwi3nuj.CareError>,
          _is.getType<_i77n62hw.CareGrant>,
          _is.getType<_iqswazxf.CareNotice>,
          _is.getType<_icud0itx.CarePhoto>,
          _is.getType<_ixget6ch.CareProfile>,
          _is.getType<_idt60dcy.CareScore>,
          _is.getType<_ij2jxwt6.Decision>,
          _is.getType<_ihvh5c6k.DeviceInfo>,
          _is.getType<_i35vfplt.Difficulty>,
          _is.getType<_icjvpd2f.PatientMemory>,
          _is.getType<_i0rufr1u.PlayView>,
          _is.getType<_ib8qttyz.ReviewItem>,
          _is.getType<_i7hd3p2i.StoryDraft>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i503ml2c.BookEntry?>,
          _is.getType<_io7y7avm.CareDevice?>,
          _is.getType<_irwi3nuj.CareError?>,
          _is.getType<_i77n62hw.CareGrant?>,
          _is.getType<_iqswazxf.CareNotice?>,
          _is.getType<_icud0itx.CarePhoto?>,
          _is.getType<_ixget6ch.CareProfile?>,
          _is.getType<_idt60dcy.CareScore?>,
          _is.getType<_ij2jxwt6.Decision?>,
          _is.getType<_ihvh5c6k.DeviceInfo?>,
          _is.getType<_i35vfplt.Difficulty?>,
          _is.getType<_icjvpd2f.PatientMemory?>,
          _is.getType<_i0rufr1u.PlayView?>,
          _is.getType<_ib8qttyz.ReviewItem?>,
          _is.getType<_i7hd3p2i.StoryDraft?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<String>>,
          _is.getType<List<int>>,
          _is.getType<List<String>?>,
          _is.getType<Map<String, String>>,
          _is.getType<List<_ib8qttyz.ReviewItem>>,
          _is.getType<List<_i9ikz85a.CareProfile>>,
          _is.getType<List<_iorwocpo.CareGrant>>,
          _is.getType<List<_iyvxyufh.BookEntry>>,
          _is.getType<List<_i94pno4b.Decision>>,
          _is.getType<List<_imxlgoqs.DeviceInfo>>,
          _is.getType<List<_idsajg2t.CareNotice>>,
          _is.getType<List<_id5qogjc.CareScore>>,
          _is.getType<List<_iunf103y.PatientMemory>>,
          _is.getType<List<_i839823x.Difficulty>>,
          _is.getType<List<int>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'book_entry',
      dartName: 'BookEntry',
      schema: 'public',
      module: 'nivara',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'detail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'relationship',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'familiarName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'date',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'items',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'links',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<int>',
        ),
        _isp.ColumnDefinition(
          name: 'included',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'sharing',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'approvedBy',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'archived',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'audioTrack',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'book_entry_fk_0',
          columns: ['patientId'],
          referenceTable: 'care_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'book_entry_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'care_device',
      dartName: 'CareDevice',
      schema: 'public',
      module: 'nivara',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'digest',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expires',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'paired',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'revoked',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeen',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'care_device_fk_0',
          columns: ['patientId'],
          referenceTable: 'care_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'care_device_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'digest',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'care_grant',
      dartName: 'CareGrant',
      schema: 'public',
      module: 'nivara',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actor',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'care_grant_fk_0',
          columns: ['patientId'],
          referenceTable: 'care_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'care_grant_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'actor',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'care_notice',
      dartName: 'CareNotice',
      schema: 'public',
      module: 'nivara',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'at',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'recurrence',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'daysDone',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'care_notice_fk_0',
          columns: ['patientId'],
          referenceTable: 'care_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'care_notice_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'at',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'care_photo',
      dartName: 'CarePhoto',
      schema: 'public',
      module: 'nivara',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'entryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'jpeg',
          columnType: _isp.ColumnType.bytea,
          isNullable: false,
          dartType: 'dart:typed_data:ByteData',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'care_photo_fk_0',
          columns: ['entryId'],
          referenceTable: 'book_entry',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'care_photo_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'entryId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'care_profile',
      dartName: 'CareProfile',
      schema: 'public',
      module: 'nivara',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'preferredName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'timezone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'synthetic',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'care_score',
      dartName: 'CareScore',
      schema: 'public',
      module: 'nivara',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'roundKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'game',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'level',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'completed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'accuracy',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'hints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'attempts',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'durationMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'at',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'care_score_fk_0',
          columns: ['patientId'],
          referenceTable: 'care_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'care_score_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roundKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i503ml2c.BookEntry?>()) {
      return (data != null ? _i503ml2c.BookEntry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_io7y7avm.CareDevice?>()) {
      return (data != null ? _io7y7avm.CareDevice.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irwi3nuj.CareError?>()) {
      return (data != null ? _irwi3nuj.CareError.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i77n62hw.CareGrant?>()) {
      return (data != null ? _i77n62hw.CareGrant.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqswazxf.CareNotice?>()) {
      return (data != null ? _iqswazxf.CareNotice.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icud0itx.CarePhoto?>()) {
      return (data != null ? _icud0itx.CarePhoto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixget6ch.CareProfile?>()) {
      return (data != null ? _ixget6ch.CareProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idt60dcy.CareScore?>()) {
      return (data != null ? _idt60dcy.CareScore.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij2jxwt6.Decision?>()) {
      return (data != null ? _ij2jxwt6.Decision.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihvh5c6k.DeviceInfo?>()) {
      return (data != null ? _ihvh5c6k.DeviceInfo.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i35vfplt.Difficulty?>()) {
      return (data != null ? _i35vfplt.Difficulty.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icjvpd2f.PatientMemory?>()) {
      return (data != null ? _icjvpd2f.PatientMemory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0rufr1u.PlayView?>()) {
      return (data != null ? _i0rufr1u.PlayView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ib8qttyz.ReviewItem?>()) {
      return (data != null ? _ib8qttyz.ReviewItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7hd3p2i.StoryDraft?>()) {
      return (data != null ? _i7hd3p2i.StoryDraft.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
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
    if (t == List<_i9ikz85a.CareProfile>) {
      return (data as List)
              .map((e) => deserialize<_i9ikz85a.CareProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_iorwocpo.CareGrant>) {
      return (data as List)
              .map((e) => deserialize<_iorwocpo.CareGrant>(e))
              .toList()
          as T;
    }
    if (t == List<_iyvxyufh.BookEntry>) {
      return (data as List)
              .map((e) => deserialize<_iyvxyufh.BookEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i94pno4b.Decision>) {
      return (data as List)
              .map((e) => deserialize<_i94pno4b.Decision>(e))
              .toList()
          as T;
    }
    if (t == List<_imxlgoqs.DeviceInfo>) {
      return (data as List)
              .map((e) => deserialize<_imxlgoqs.DeviceInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_idsajg2t.CareNotice>) {
      return (data as List)
              .map((e) => deserialize<_idsajg2t.CareNotice>(e))
              .toList()
          as T;
    }
    if (t == List<_id5qogjc.CareScore>) {
      return (data as List)
              .map((e) => deserialize<_id5qogjc.CareScore>(e))
              .toList()
          as T;
    }
    if (t == List<_iunf103y.PatientMemory>) {
      return (data as List)
              .map((e) => deserialize<_iunf103y.PatientMemory>(e))
              .toList()
          as T;
    }
    if (t == List<_i839823x.Difficulty>) {
      return (data as List)
              .map((e) => deserialize<_i839823x.Difficulty>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('nivara', this);
    _iacs.Protocol().registerHostProtocol('nivara', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i503ml2c.BookEntry:
        return _i503ml2c.BookEntry.t;
      case _io7y7avm.CareDevice:
        return _io7y7avm.CareDevice.t;
      case _i77n62hw.CareGrant:
        return _i77n62hw.CareGrant.t;
      case _iqswazxf.CareNotice:
        return _iqswazxf.CareNotice.t;
      case _icud0itx.CarePhoto:
        return _icud0itx.CarePhoto.t;
      case _ixget6ch.CareProfile:
        return _ixget6ch.CareProfile.t;
      case _idt60dcy.CareScore:
        return _idt60dcy.CareScore.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
