import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'advanced_sort_service.dart';

/// Özel sıralama tipleri
enum CustomSortType {
  string,
  number,
  bool,
  date,
  month,
  dateTime,
  boolean,
  statusPaidBool,
  truncateText,
  taskType,
  statusLeave,
  isActive,
  image,
  gender,
  educationStatus,
  scorecardStatus,
  status,
  accommodationType,
  travelAllowanceType,
  statusBool,
  statusText,
  screenSize,
  productType,
  ramSize,
  processorType,
  storageType,
  warranty,
  vacationTime,
  payrollStatus,
  payrollStatusUser,
  leaveDateTime,
  leaveDefinitionStatus,
  downloadColumn,
  custom,
}

/// Tablo sıralama yapılandırması
class TableSortConfig {
  final String storagePrefix;

  TableSortConfig({required this.storagePrefix});
}

/// Sıralama durumu
class SortState {
  final String column;
  final SortDirection direction;
  final CustomSortType type;
  final bool ignoreCase;
  final NullsPosition nullsPosition;

  SortState({
    required this.column,
    required this.direction,
    required this.type,
    this.ignoreCase = true,
    this.nullsPosition = NullsPosition.last,
  });

  SortState copyWith({
    String? column,
    SortDirection? direction,
    CustomSortType? type,
    bool? ignoreCase,
    NullsPosition? nullsPosition,
  }) {
    return SortState(
      column: column ?? this.column,
      direction: direction ?? this.direction,
      type: type ?? this.type,
      ignoreCase: ignoreCase ?? this.ignoreCase,
      nullsPosition: nullsPosition ?? this.nullsPosition,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'column': column,
      'direction': direction.name,
      'type': type.name,
      'ignoreCase': ignoreCase,
      'nullsPosition': nullsPosition.name,
    };
  }

  factory SortState.fromJson(Map<String, dynamic> json) {
    return SortState(
      column: json['column'] as String? ?? '',
      direction: SortDirection.values.firstWhere(
        (e) => e.name == json['direction'],
        orElse: () => SortDirection.none,
      ),
      type: CustomSortType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => CustomSortType.string,
      ),
      ignoreCase: json['ignoreCase'] as bool? ?? true,
      nullsPosition: NullsPosition.values.firstWhere(
        (e) => e.name == json['nullsPosition'],
        orElse: () => NullsPosition.last,
      ),
    );
  }
}

/// Tablo sıralama servisi
class TableSortService extends ChangeNotifier {
  final AdvancedSortService _advancedSortService = AdvancedSortService();

  Map<String, SortDirection> _sortStates = {};
  SortState _currentSort = SortState(
    column: '',
    direction: SortDirection.none,
    type: CustomSortType.string,
    ignoreCase: true,
    nullsPosition: NullsPosition.last,
  );
  String? _activeColumn;

  String _storagePrefix = 'table_sort';
  Map<String, String> _storageKeys = {};

  // Getters
  Map<String, SortDirection> get sortStates => _sortStates;
  SortState get currentSort => _currentSort;
  String? get activeColumn => _activeColumn;

  TableSortService() {
    _updateStorageKeys();
    _loadStateFromStorage();
  }

  /// Servisi yapılandırma
  void configure(TableSortConfig config) {
    _storagePrefix = config.storagePrefix;
    _updateStorageKeys();
    _initializeStorageIfNeeded();
    _loadStateFromStorage();
  }

  /// Storage anahtarlarını güncelleme
  void _updateStorageKeys() {
    _storageKeys = {
      'SORT_STATES': '${_storagePrefix}_sortStates',
      'CURRENT_SORT': '${_storagePrefix}_currentSort',
      'ACTIVE_COLUMN': '${_storagePrefix}_activeColumn',
    };
  }

  /// Storage'ı başlatma
  Future<void> _initializeStorageIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();

    if (!prefs.containsKey(_storageKeys['SORT_STATES']!)) {
      await prefs.setString(_storageKeys['SORT_STATES']!, jsonEncode({}));
    }

    if (!prefs.containsKey(_storageKeys['CURRENT_SORT']!)) {
      await prefs.setString(
        _storageKeys['CURRENT_SORT']!,
        jsonEncode({
          'column': '',
          'direction': 'none',
          'type': 'string',
          'ignoreCase': true,
          'nullsPosition': 'last',
        }),
      );
    }

    if (!prefs.containsKey(_storageKeys['ACTIVE_COLUMN']!)) {
      await prefs.setString(_storageKeys['ACTIVE_COLUMN']!, jsonEncode(null));
    }
  }

  /// Kolonları başlatma
  Future<void> initializeColumns(List<String> columns) async {
    final savedStates = await _loadStateFromStorage();

    if (savedStates == null || savedStates.isEmpty) {
      final sortStates = <String, SortDirection>{};
      for (final column in columns) {
        sortStates[column] = SortDirection.none;
      }

      _sortStates = sortStates;
      await _saveStateToStorage();
      notifyListeners();
    }
  }

  /// Sıralamayı değiştirme
  Future<SortDirection> toggleSort(
    String column, {
    CustomSortType type = CustomSortType.string,
  }) async {
    if (_activeColumn != null && _activeColumn != column) {
      _sortStates[_activeColumn!] = SortDirection.none;
    }

    final currentDirection = _sortStates[column] ?? SortDirection.none;
    SortDirection newDirection;

    switch (currentDirection) {
      case SortDirection.none:
        newDirection = SortDirection.asc;
        break;
      case SortDirection.asc:
        newDirection = SortDirection.desc;
        break;
      case SortDirection.desc:
        newDirection = SortDirection.none;
        break;
    }

    _sortStates[column] = newDirection;
    _activeColumn = column;

    _currentSort = SortState(
      column: column,
      direction: newDirection,
      type: type,
      ignoreCase: true,
      nullsPosition: NullsPosition.last,
    );

    await _saveStateToStorage();
    notifyListeners();

    return newDirection;
  }

  /// Kaydedilmiş sıralamayı uygulama
  List<T> applySavedSort<T>(List<T> data) {
    if (_currentSort.direction != SortDirection.none &&
        _currentSort.column.isNotEmpty) {
      return sortData(data, _currentSort);
    }
    return data;
  }

  /// Veriyi sıralama
  List<T> sortData<T>(List<T> data, SortState sortState) {
    if (sortState.direction == SortDirection.none || sortState.column.isEmpty) {
      return data;
    }

    // CustomSortType'ı SortType'a çevirme
    SortType basicType;
    switch (sortState.type) {
      case CustomSortType.number:
      case CustomSortType.ramSize:
        basicType = SortType.number;
        break;
      case CustomSortType.date:
      case CustomSortType.dateTime:
      case CustomSortType.month:
      case CustomSortType.leaveDateTime:
        basicType = SortType.date;
        break;
      case CustomSortType.bool:
      case CustomSortType.boolean:
      case CustomSortType.statusPaidBool:
      case CustomSortType.statusBool:
      case CustomSortType.isActive:
        basicType = SortType.boolean;
        break;
      default:
        basicType = SortType.string;
    }

    final config = SortConfig(
      column: sortState.column,
      direction: sortState.direction,
      type: basicType,
      ignoreCase: sortState.ignoreCase,
      nullsPosition: sortState.nullsPosition,
    );

    return _advancedSortService.sortData(data, config);
  }

  /// Sıralama ikonu alma
  String getSortIcon(String column) {
    final sortState = _sortStates[column];
    switch (sortState) {
      case SortDirection.asc:
        return 'arrow_upward';
      case SortDirection.desc:
        return 'arrow_downward';
      default:
        return 'sort';
    }
  }

  /// Storage'dan durum yükleme
  Future<Map<String, dynamic>?> _loadStateFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedStates = prefs.getString(_storageKeys['SORT_STATES']!);
      final savedSort = prefs.getString(_storageKeys['CURRENT_SORT']!);
      final savedColumn = prefs.getString(_storageKeys['ACTIVE_COLUMN']!);

      if (savedStates != null) {
        final states = jsonDecode(savedStates) as Map<String, dynamic>;
        _sortStates = states.map((key, value) {
          return MapEntry(
            key,
            SortDirection.values.firstWhere(
              (e) => e.name == value,
              orElse: () => SortDirection.none,
            ),
          );
        });
      }

      if (savedSort != null) {
        final sort = jsonDecode(savedSort) as Map<String, dynamic>;
        _currentSort = SortState.fromJson(sort);
      }

      if (savedColumn != null) {
        _activeColumn = jsonDecode(savedColumn) as String?;
      }

      notifyListeners();
      return savedStates != null ? jsonDecode(savedStates) : null;
    } catch (e) {
      debugPrint('Sıralama durumu yüklenirken hata: $e');
      return null;
    }
  }

  /// Storage'a durum kaydetme
  Future<void> _saveStateToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final statesMap = _sortStates.map((key, value) {
        return MapEntry(key, value.name);
      });

      await prefs.setString(
        _storageKeys['SORT_STATES']!,
        jsonEncode(statesMap),
      );

      await prefs.setString(
        _storageKeys['CURRENT_SORT']!,
        jsonEncode(_currentSort.toJson()),
      );

      await prefs.setString(
        _storageKeys['ACTIVE_COLUMN']!,
        jsonEncode(_activeColumn),
      );
    } catch (e) {
      debugPrint('Sıralama durumu kaydedilirken hata: $e');
    }
  }

  /// Sıralamayı sıfırlama
  Future<void> resetSort() async {
    _sortStates.forEach((key, value) {
      _sortStates[key] = SortDirection.none;
    });
    _activeColumn = null;
    _currentSort = SortState(
      column: '',
      direction: SortDirection.none,
      type: CustomSortType.string,
      ignoreCase: true,
      nullsPosition: NullsPosition.last,
    );

    await _saveStateToStorage();
    notifyListeners();
  }

  /// Belirli bir kolonu sıfırlama
  Future<void> resetColumn(String column) async {
    _sortStates[column] = SortDirection.none;
    if (_activeColumn == column) {
      _activeColumn = null;
      _currentSort = SortState(
        column: '',
        direction: SortDirection.none,
        type: CustomSortType.string,
        ignoreCase: true,
        nullsPosition: NullsPosition.last,
      );
    }

    await _saveStateToStorage();
    notifyListeners();
  }
}
