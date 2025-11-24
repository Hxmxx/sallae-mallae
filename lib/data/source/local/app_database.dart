import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'app_database.g.dart';

// 청약 일정 테이블
@DataClassName('SubscriptionNoticeEntity')
class SubscriptionNotices extends Table {
  TextColumn get pblancNo => text()(); // 공고번호 (PK)
  TextColumn get houseManageNo => text()(); // 주택관리번호 (PK)
  TextColumn get houseName => text()(); // 주택명
  TextColumn get supplyAddress => text()(); // 공급위치
  TextColumn get recruitmentDate => text().named('RCRIT_PBLANC_DE')(); // 모집공고일
  TextColumn get winnerAnnouncementDate => text().named('PRZWNER_PRESNATN_DE')(); // 당첨자발표일
  TextColumn get contractStartDate => text()(); // 계약시작일
  TextColumn get contractEndDate => text()(); // 계약종료일
  IntColumn get totalSupplyHouseholdCount => integer().nullable()(); // 공급세대수
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {pblancNo, houseManageNo};
}

// 가점 계산 히스토리 테이블
class ScoreHistories extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get homelessYears => integer()();
  IntColumn get dependentCount => integer()();
  IntColumn get accountYears => integer()();
  IntColumn get totalScore => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [SubscriptionNotices, ScoreHistories])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // 개발 단계이므로 스키마 변경 시 테이블 재생성 (데이터 초기화)
        await m.deleteTable(subscriptionNotices.actualTableName);
        await m.createTable(subscriptionNotices);
      }
    },
  );

  // CRUD Operations
  Future<List<SubscriptionNoticeEntity>> getAllNotices() => select(subscriptionNotices).get();
  
  Future<void> insertNotices(List<SubscriptionNoticeEntity> notices) async {
    await batch((batch) {
      batch.insertAll(subscriptionNotices, notices, mode: InsertMode.insertOrReplace);
    });
  }

  // Score History CRUD
  Future<List<ScoreHistory>> getAllScoreHistories() => 
      (select(scoreHistories)..orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)])).get();

  Future<int> insertScoreHistory(ScoreHistoriesCompanion history) => 
      into(scoreHistories).insert(history);
      
  Future<void> deleteScoreHistory(int id) =>
      (delete(scoreHistories)..where((t) => t.id.equals(id))).go();

  // Favorites
  Future<void> toggleFavorite(String pblancNo, String houseManageNo, bool isFavorite) {
    return (update(subscriptionNotices)
      ..where((t) => t.pblancNo.equals(pblancNo) & t.houseManageNo.equals(houseManageNo))
    ).write(SubscriptionNoticesCompanion(isFavorite: Value(isFavorite)));
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

// Database Provider
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});
