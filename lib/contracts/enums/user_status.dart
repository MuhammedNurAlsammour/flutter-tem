enum UserStatus {
  active,
  inactive,
  pending,
  suspended,
  deleted;

  String get displayName {
    switch (this) {
      case UserStatus.active:
        return 'نشط';
      case UserStatus.inactive:
        return 'غير نشط';
      case UserStatus.pending:
        return 'في الانتظار';
      case UserStatus.suspended:
        return 'موقوف';
      case UserStatus.deleted:
        return 'محذوف';
    }
  }

  bool get isActive => this == UserStatus.active;
  bool get isInactive => this == UserStatus.inactive;
  bool get isPending => this == UserStatus.pending;
  bool get isSuspended => this == UserStatus.suspended;
  bool get isDeleted => this == UserStatus.deleted;
}

enum ApiStatus {
  initial,
  loading,
  success,
  error,
  empty;

  bool get isInitial => this == ApiStatus.initial;
  bool get isLoading => this == ApiStatus.loading;
  bool get isSuccess => this == ApiStatus.success;
  bool get isError => this == ApiStatus.error;
  bool get isEmpty => this == ApiStatus.empty;
}

enum ThemeMode {
  light,
  dark,
  system;

  String get displayName {
    switch (this) {
      case ThemeMode.light:
        return 'فاتح';
      case ThemeMode.dark:
        return 'داكن';
      case ThemeMode.system:
        return 'النظام';
    }
  }
}

enum Language {
  arabic('ar', 'العربية'),
  english('en', 'English');

  const Language(this.code, this.name);
  final String code;
  final String name;

  static Language fromCode(String code) {
    return Language.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => Language.arabic,
    );
  }
}

enum SortOrder {
  ascending,
  descending;

  String get displayName {
    switch (this) {
      case SortOrder.ascending:
        return 'تصاعدي';
      case SortOrder.descending:
        return 'تنازلي';
    }
  }

  bool get isAscending => this == SortOrder.ascending;
  bool get isDescending => this == SortOrder.descending;
} 