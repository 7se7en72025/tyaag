import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

part 'app_database.g.dart';

// ── Tables ──────────────────────────────────────────

class Modules extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get icon => text()();
  BoolColumn get enabled => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class Habits extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get icon => text()();
  TextColumn get category => text().withDefault(const Constant('sadhna'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  BoolColumn get isNegative => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class HabitEntries extends Table {
  TextColumn get id => text()();
  TextColumn get habitId => text().references(Habits, #id)();
  DateTimeColumn get date => dateTime()();
  BoolColumn get completed => boolean().withDefault(const Constant(true))();
  IntColumn get value => integer().withDefault(const Constant(1))();
  TextColumn get note => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [{habitId, date}];
}

class TimelineBlocks extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  IntColumn get startHour => integer()();
  IntColumn get endHour => integer()();
  TextColumn get category => text()();
  TextColumn get label => text().nullable()();
  IntColumn get colorValue => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class InventoryItems extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get unit => text().withDefault(const Constant('pcs'))();
  RealColumn get quantity => real().withDefault(const Constant(0))();
  RealColumn get lowStockThreshold => real().withDefault(const Constant(1))();
  TextColumn get category => text().withDefault(const Constant('general'))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastPurchased => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class InventoryLogs extends Table {
  TextColumn get id => text()();
  TextColumn get itemId => text().references(InventoryItems, #id)();
  RealColumn get quantityChange => real()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class FinanceEntries extends Table {
  TextColumn get id => text()();
  RealColumn get amount => real()();
  TextColumn get type => text()(); // income, expense
  TextColumn get category => text()();
  TextColumn get note => text().nullable()();
  TextColumn get contactId => text().nullable()();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class LedgerEntries extends Table {
  TextColumn get id => text()();
  TextColumn get contactName => text()();
  RealColumn get amount => real()();
  TextColumn get direction => text()(); // lent, borrowed
  TextColumn get reason => text().nullable()();
  BoolColumn get isSettled => boolean().withDefault(const Constant(false))();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get dueDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Bills extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  RealColumn get amount => real().nullable()();
  DateTimeColumn get dueDate => dateTime()();
  BoolColumn get isPaid => boolean().withDefault(const Constant(false))();
  TextColumn get frequency => text().withDefault(const Constant('monthly'))();

  @override
  Set<Column> get primaryKey => {id};
}

class QuickAddEntries extends Table {
  TextColumn get id => text()();
  TextColumn get rawInput => text()();
  TextColumn get parsedModule => text()();
  TextColumn get parsedItem => text().nullable()();
  RealColumn get parsedQuantity => real().nullable()();
  TextColumn get parsedUnit => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class UserSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

// ── Database ──────────────────────────────────────────

@DriftDatabase(tables: [
  Modules,
  Habits,
  HabitEntries,
  TimelineBlocks,
  InventoryItems,
  InventoryLogs,
  FinanceEntries,
  LedgerEntries,
  Bills,
  QuickAddEntries,
  UserSettings,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedModules();
        },
      );

  Future<void> _seedModules() async {
    final now = DateTime.now();
    final defaultModules = [
      ('habits', 'Habits', 'check_circle', true, 0),
      ('timeline', 'Time Tracker', 'schedule', true, 1),
      ('spiritual', 'Spiritual', 'church', true, 2),
      ('inventory', 'Household', 'kitchen', true, 3),
      ('finance', 'Finance', 'account_balance_wallet', true, 4),
      ('bills', 'Bills & Dues', 'receipt_long', true, 5),
      ('health', 'Health', 'favorite', false, 6),
      ('vehicle', 'Vehicle', 'directions_car', false, 7),
      ('pets', 'Pets', 'pets', false, 8),
      ('plants', 'Plants', 'eco', false, 9),
      ('documents', 'Documents', 'folder', false, 10),
      ('relationships', 'People', 'people', false, 11),
    ];

    for (final m in defaultModules) {
      await into(modules).insert(ModulesCompanion.insert(
        id: m.$1,
        name: m.$2,
        icon: m.$3,
        enabled: Value(m.$4),
        sortOrder: Value(m.$5),
      ));
    }
  }

  // ── Habits ──────────────────────────────────────────

  Future<List<Habit>> getActiveHabits() async {
    return (select(habits)..where((h) => h.isActive.equals(true))).get();
  }

  Stream<List<Habit>> watchActiveHabits() {
    return (select(habits)..where((h) => h.isActive.equals(true))
          ..orderBy([(h) => OrderingTerm.asc(h.sortOrder)]))
        .watch();
  }

  Future<void> createHabit(HabitsCompanion habit) async {
    await into(habits).insert(habit);
  }

  Future<void> toggleHabitEntry(String habitId, DateTime date) async {
    final day = DateTime(date.year, date.month, date.day);
    final existing = await (select(habitEntries)
          ..where((e) => e.habitId.equals(habitId) & e.date.equals(day)))
        .getSingleOrNull();

    if (existing != null) {
      await (update(habitEntries)..where((e) => e.id.equals(existing.id)))
          .write(HabitEntriesCompanion(completed: Value(!existing.completed)));
    } else {
      await into(habitEntries).insert(HabitEntriesCompanion.insert(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        habitId: habitId,
        date: day,
        completed: const Value(true),
      ));
    }
  }

  Stream<List<HabitEntry>> watchHabitEntriesForDate(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return (select(habitEntries)..where((e) => e.date.equals(day))).watch();
  }

  Future<int> getStreak(String habitId) async {
    final entries = await (select(habitEntries)
          ..where((e) => e.habitId.equals(habitId) & e.completed.equals(true))
          ..orderBy([(e) => OrderingTerm.desc(e.date)]))
        .get();

    if (entries.isEmpty) return 0;

    int streak = 0;
    DateTime checkDate = DateTime.now();
    checkDate = DateTime(checkDate.year, checkDate.month, checkDate.day);

    final entryDates = entries.map((e) => DateTime(e.date.year, e.date.month, e.date.day)).toSet();

    for (int i = 0; i < 365; i++) {
      final dayToCheck = checkDate.subtract(Duration(days: i));
      if (entryDates.contains(dayToCheck)) {
        streak++;
      } else if (i > 0) {
        break;
      }
    }
    return streak;
  }

  // ── Timeline ──────────────────────────────────────────

  Stream<List<TimelineBlock>> watchTimelineForDate(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    final nextDay = day.add(const Duration(days: 1));
    return (select(timelineBlocks)
          ..where((b) => b.date.isBiggerOrEqualValue(day) & b.date.isSmallerThanValue(nextDay))
          ..orderBy([(b) => OrderingTerm.asc(b.startHour)]))
        .watch();
  }

  Future<void> addTimelineBlock(TimelineBlocksCompanion block) async {
    await into(timelineBlocks).insert(block);
  }

  // ── Inventory ──────────────────────────────────────────

  Stream<List<InventoryItem>> watchActiveInventory() {
    return (select(inventoryItems)
          ..where((i) => i.isActive.equals(true))
          ..orderBy([(i) => OrderingTerm.asc(i.name)]))
        .watch();
  }

  Future<void> addInventoryItem(InventoryItemsCompanion item) async {
    await into(inventoryItems).insert(item);
  }

  Future<void> logInventoryChange(String itemId, double quantityChange, String? note) async {
    final item = await (select(inventoryItems)..where((i) => i.id.equals(itemId))).getSingle();
    final newQty = (item.quantity + quantityChange).clamp(0.0, 999999.0);

    await (update(inventoryItems)..where((i) => i.id.equals(itemId)))
        .write(InventoryItemsCompanion(quantity: Value(newQty)));

    await into(inventoryLogs).insert(InventoryLogsCompanion.insert(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      itemId: itemId,
      quantityChange: quantityChange,
      note: Value(note),
      createdAt: DateTime.now(),
    ));
  }

  Future<void> removeInventoryItem(String itemId) async {
    await (update(inventoryItems)..where((i) => i.id.equals(itemId)))
        .write(InventoryItemsCompanion(isActive: const Value(false)));
  }

  // ── Finance ──────────────────────────────────────────

  Stream<List<FinanceEntry>> watchFinanceEntries() {
    return (select(financeEntries)
          ..orderBy([(e) => OrderingTerm.desc(e.date)]))
        .watch();
  }

  Future<void> addFinanceEntry(FinanceEntriesCompanion entry) async {
    await into(financeEntries).insert(entry);
  }

  Future<double> getWeekExpense() async {
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    final entries = await (select(financeEntries)
          ..where((e) => e.type.equals('expense') & e.date.isBiggerOrEqualValue(weekAgo)))
        .get();
    double total = 0.0;
    for (final e in entries) {
      total += e.amount;
    }
    return total;
  }

  // ── Bills ──────────────────────────────────────────

  Stream<List<Bill>> watchUpcomingBills() {
    return (select(bills)
          ..where((b) => b.isPaid.equals(false))
          ..orderBy([(b) => OrderingTerm.asc(b.dueDate)]))
        .watch();
  }

  Future<void> addBill(BillsCompanion bill) async {
    await into(bills).insert(bill);
  }

  Future<void> markBillPaid(String billId) async {
    await (update(bills)..where((b) => b.id.equals(billId)))
        .write(BillsCompanion(isPaid: const Value(true)));
  }

  // ── Ledger ──────────────────────────────────────────

  Stream<List<LedgerEntry>> watchLedgerEntries() {
    return (select(ledgerEntries)
          ..orderBy([(e) => OrderingTerm.desc(e.date)]))
        .watch();
  }

  Future<void> addLedgerEntry(LedgerEntriesCompanion entry) async {
    await into(ledgerEntries).insert(entry);
  }

  // ── Quick Add ──────────────────────────────────────────

  Future<void> saveQuickAdd(QuickAddEntriesCompanion entry) async {
    await into(quickAddEntries).insert(entry);
  }

  Stream<List<QuickAddEntry>> watchRecentQuickAdds({int limit = 5}) {
    return (select(quickAddEntries)
          ..orderBy([(e) => OrderingTerm.desc(e.createdAt)])
          ..limit(limit))
        .watch();
  }

  // ── Settings ──────────────────────────────────────────

  Future<void> setSetting(String key, String value) async {
    await into(userSettings).insertOnConflictUpdate(
      UserSettingsCompanion.insert(key: key, value: value),
    );
  }

  Future<String?> getSetting(String key) async {
    final row = await (select(userSettings)..where((s) => s.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'niyam.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
