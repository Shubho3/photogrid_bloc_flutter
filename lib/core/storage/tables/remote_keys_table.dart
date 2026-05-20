import 'package:drift/drift.dart';

@DataClassName('RemoteKeyRow')
class RemoteKeys extends Table {
  IntColumn get photoId => integer().named('photo_id')();
  IntColumn get prevKey => integer().nullable().named('prev_key')();
  IntColumn get nextKey => integer().nullable().named('next_key')();

  @override
  Set<Column<Object>> get primaryKey => {photoId};

  @override
  String get tableName => 'remote_keys';
}
