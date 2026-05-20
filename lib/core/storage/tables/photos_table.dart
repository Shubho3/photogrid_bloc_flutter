import 'package:drift/drift.dart';

@DataClassName('PhotoRow')
class Photos extends Table {
  IntColumn get id => integer()();
  IntColumn get width => integer()();
  IntColumn get height => integer()();
  TextColumn get url => text()();
  TextColumn get photographer => text()();
  TextColumn get photographerUrl => text().named('photographer_url')();
  IntColumn get photographerId => integer().named('photographer_id')();
  TextColumn get avgColor => text().named('avg_color')();
  TextColumn get alt => text()();

  TextColumn get srcOriginal => text().named('src_original')();
  TextColumn get srcLarge2x => text().named('src_large2x')();
  TextColumn get srcLarge => text().named('src_large')();
  TextColumn get srcMedium => text().named('src_medium')();
  TextColumn get srcSmall => text().named('src_small')();
  TextColumn get srcPortrait => text().named('src_portrait')();
  TextColumn get srcLandscape => text().named('src_landscape')();
  TextColumn get srcTiny => text().named('src_tiny')();

  IntColumn get page => integer()();
  IntColumn get position => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  String get tableName => 'photos';
}
