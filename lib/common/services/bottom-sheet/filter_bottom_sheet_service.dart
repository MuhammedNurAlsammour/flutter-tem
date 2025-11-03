import '../../../core/services/index.dart';

/// Filtreleme veri modeli
class FilterData<T> {
  final List<T> available;
  final List<T> selected;
  final List<dynamic> originalData;

  FilterData({
    required this.available,
    required this.selected,
    required this.originalData,
  });

  FilterData<T> copyWith({
    List<T>? available,
    List<T>? selected,
    List<dynamic>? originalData,
  }) {
    return FilterData<T>(
      available: available ?? this.available,
      selected: selected ?? this.selected,
      originalData: originalData ?? this.originalData,
    );
  }
}

/// Kullanıcı tanımları filtreleme verisi
class UserDefinitionsFilterData {
  final List<String> availableRoles;
  final List<String> selectedRoles;
  final List<dynamic> originalData;

  UserDefinitionsFilterData({
    required this.availableRoles,
    required this.selectedRoles,
    required this.originalData,
  });
}

/// Birim filtreleme verisi
class UniteFilterData {
  final List<String> availableUnites;
  final List<String> selectedUnites;
  final List<dynamic> originalData;

  UniteFilterData({
    required this.availableUnites,
    required this.selectedUnites,
    required this.originalData,
  });
}

/// Kurum filtreleme verisi
class InstitutionFilterData {
  final List<String> availableInstitutions;
  final List<String> selectedInstitutions;
  final List<dynamic> originalData;

  InstitutionFilterData({
    required this.availableInstitutions,
    required this.selectedInstitutions,
    required this.originalData,
  });
}

/// Ünvan filtreleme verisi
class TitleFilterData {
  final List<String> availableTitles;
  final List<String> selectedTitles;
  final List<dynamic> originalData;

  TitleFilterData({
    required this.availableTitles,
    required this.selectedTitles,
    required this.originalData,
  });
}

/// Durum filtreleme verisi
class StatusFilterData {
  final bool? initialStatus;

  StatusFilterData({this.initialStatus});
}

/// Filter Bottom Sheet Service
class FilterBottomSheetService extends BaseFilterBottomSheetService {
  /// Kullanıcı tanımları filtre sheet'i aç
  Future<UserDefinitionsFilterData?> openFilterSheet({
    required dynamic context,
    required List<String> availableRoles,
    required List<String> selectedRoles,
    required List<dynamic> originalData,
    required dynamic Function(UserDefinitionsFilterData) builder,
  }) async {
    final data = UserDefinitionsFilterData(
      availableRoles: availableRoles,
      selectedRoles: selectedRoles,
      originalData: originalData,
    );

    return await showBottomSheet<UserDefinitionsFilterData>(
      context: context,
      config: const BottomSheetConfig(
        title: 'Filtrele',
        isScrollControlled: true,
      ),
      builder: (context) => builder(data),
    );
  }

  /// Durum filtresi aç
  Future<bool?> openStatusFilter({
    required dynamic context,
    bool? initialStatus,
    required dynamic Function(StatusFilterData) builder,
  }) async {
    final data = StatusFilterData(initialStatus: initialStatus);

    return await showBottomSheet<bool>(
      context: context,
      config: const BottomSheetConfig(
        title: 'Durum Filtrele',
        isScrollControlled: false,
      ),
      builder: (context) => builder(data),
    );
  }

  /// Genel filtre sheet'i (özelleştirilebilir)
  Future<T?> openCustomFilterSheet<T>({
    required dynamic context,
    required dynamic content,
    String title = 'Filtrele',
    bool showActions = true,
    String confirmText = 'Uygula',
    String cancelText = 'İptal',
  }) async {
    if (showActions) {
      final result = await showConfirmBottomSheet(
        context: context,
        content: content,
        title: title,
        confirmText: confirmText,
        cancelText: cancelText,
      );

      return result == true ? (true as T) : null;
    } else {
      return await showBottomSheet<T>(
        context: context,
        config: BottomSheetConfig(title: title),
        builder: (context) => content,
      );
    }
  }
}
