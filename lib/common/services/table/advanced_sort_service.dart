/// Sıralama yönü enum'ı
enum SortDirection {
  asc,
  desc,
  none,
}

/// Sıralama tipi enum'ı
enum SortType {
  string,
  number,
  date,
  boolean,
}

/// Null değerlerin konumu
enum NullsPosition {
  first,
  last,
}

/// Sıralama yapılandırma sınıfı
class SortConfig {
  final String column;
  final SortDirection direction;
  final SortType type;
  final bool ignoreCase;
  final NullsPosition nullsPosition;

  SortConfig({
    required this.column,
    required this.direction,
    required this.type,
    this.ignoreCase = true,
    this.nullsPosition = NullsPosition.last,
  });

  SortConfig copyWith({
    String? column,
    SortDirection? direction,
    SortType? type,
    bool? ignoreCase,
    NullsPosition? nullsPosition,
  }) {
    return SortConfig(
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

  factory SortConfig.fromJson(Map<String, dynamic> json) {
    return SortConfig(
      column: json['column'] as String,
      direction: SortDirection.values.firstWhere(
        (e) => e.name == json['direction'],
        orElse: () => SortDirection.none,
      ),
      type: SortType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => SortType.string,
      ),
      ignoreCase: json['ignoreCase'] as bool? ?? true,
      nullsPosition: NullsPosition.values.firstWhere(
        (e) => e.name == json['nullsPosition'],
        orElse: () => NullsPosition.last,
      ),
    );
  }
}

/// Gelişmiş sıralama servisi
class AdvancedSortService {
  /// Veriyi sıralama
  List<T> sortData<T>(List<T> data, SortConfig config) {
    if (data.isEmpty || config.direction == SortDirection.none) {
      return data;
    }

    final sortedData = List<T>.from(data);
    sortedData.sort((a, b) {
      final valueA = _getPropertyByString(a, config.column);
      final valueB = _getPropertyByString(b, config.column);
      return _compare(valueA, valueB, config);
    });

    return sortedData;
  }

  /// İki değeri karşılaştırma
  int _compare(dynamic valueA, dynamic valueB, SortConfig config) {
    // Null değerleri yönetme
    if (valueA == null) {
      return config.nullsPosition == NullsPosition.first ? -1 : 1;
    }
    if (valueB == null) {
      return config.nullsPosition == NullsPosition.first ? 1 : -1;
    }

    int result = 0;

    switch (config.type) {
      case SortType.number:
        final numA = _toNumber(valueA);
        final numB = _toNumber(valueB);
        if (numA == null && numB == null) {
          result = 0;
        } else if (numA == null) {
          result = 1;
        } else if (numB == null) {
          result = -1;
        } else {
          result = numA.compareTo(numB);
        }
        break;

      case SortType.date:
        final dateA = _toDateTime(valueA);
        final dateB = _toDateTime(valueB);
        if (dateA == null && dateB == null) {
          result = 0;
        } else if (dateA == null) {
          result = 1;
        } else if (dateB == null) {
          result = -1;
        } else {
          result = dateA.compareTo(dateB);
        }
        break;

      case SortType.boolean:
        // Boolean değerler için, true "büyük" olarak kabul edilir
        final boolA = _toBoolean(valueA);
        final boolB = _toBoolean(valueB);
        if (boolA == boolB) {
          result = 0;
        } else if (boolA) {
          result = 1;
        } else {
          result = -1;
        }
        break;

      case SortType.string:
      default:
        String strA = valueA.toString();
        String strB = valueB.toString();

        if (config.ignoreCase) {
          strA = strA.toLowerCase();
          strB = strB.toLowerCase();
        }

        result = strA.compareTo(strB);
        break;
    }

    return config.direction == SortDirection.desc ? -result : result;
  }

  /// Nesne içinden noktalı yol ile özellik alma
  /// Örnek: "user.profile.name"
  dynamic _getPropertyByString(dynamic obj, String path) {
    if (obj == null) return null;

    final parts = path.split('.');
    dynamic current = obj;

    for (final part in parts) {
      if (current == null) return null;

      if (current is Map) {
        current = current[part];
      } else {
        try {
          // Reflection kullanarak özellik alma (basit durum için)
          current = (current as dynamic)[part];
        } catch (e) {
          return null;
        }
      }
    }

    return current;
  }

  /// Değeri sayıya çevirme
  num? _toNumber(dynamic value) {
    if (value == null) return null;
    if (value is num) return value;
    if (value is String) {
      return num.tryParse(value);
    }
    return null;
  }

  /// Değeri DateTime'a çevirme
  DateTime? _toDateTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) {
      return DateTime.tryParse(value);
    }
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    return null;
  }

  /// Değeri boolean'a çevirme
  bool _toBoolean(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    if (value is num) {
      return value != 0;
    }
    return false;
  }
}
