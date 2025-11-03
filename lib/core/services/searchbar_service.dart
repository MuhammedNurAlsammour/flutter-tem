import 'package:flutter/material.dart';

/// Arama çubuğu servisi - metin normalizasyonu ve arama fonksiyonları için kullanılır
class SearchbarService {
  final Map<String, String> _turkishCharacterMap = {
    'ı': 'i',
    'İ': 'i',
    'ğ': 'g',
    'Ğ': 'g',
    'ü': 'u',
    'Ü': 'u',
    'ş': 's',
    'Ş': 's',
    'ö': 'o',
    'Ö': 'o',
    'ç': 'c',
    'Ç': 'c',
  };

  /// Input'a odaklan (Ctrl+F tuş kombinasyonu için)
  void focusInput(
    RawKeyEvent event,
    FocusNode focusNode,
  ) {
    // Flutter'da RawKeyEvent kullanılır
    // Bu method widget içinde kullanılmalı
    focusNode.requestFocus();
  }

  /// String'i normalize et (Türkçe karakterleri dönüştür)
  String normalizeString(String str) {
    if (str.isEmpty) return '';

    // Küçük harfe çevir ve boşlukları temizle
    String normalized = str.trim().toLowerCase();

    // Türkçe karakterleri değiştir
    _turkishCharacterMap.forEach((turkishChar, latinChar) {
      normalized = normalized.replaceAll(turkishChar, latinChar);
    });

    return normalized;
  }

  /// İsim ve soyismi normalize edip birleştir
  String normalizeAndCombineNames(String firstName, String lastName) {
    final normalizedFirst = normalizeString(firstName);
    final normalizedLast = normalizeString(lastName);
    return '$normalizedFirst ${normalizedLast}'.trim();
  }

  /// Arama sorgusuyla metin eşleşiyor mu kontrol et
  bool matchesQuery(String text, String query) {
    final normalizedText = normalizeString(text);
    final normalizedQuery = normalizeString(query);
    return normalizedText.contains(normalizedQuery);
  }

  /// Liste içinde arama yap
  List<T> filterList<T>({
    required List<T> items,
    required String query,
    required String Function(T) getSearchText,
  }) {
    if (query.isEmpty) return items;

    final normalizedQuery = normalizeString(query);

    return items.where((item) {
      final searchText = getSearchText(item);
      final normalizedText = normalizeString(searchText);
      return normalizedText.contains(normalizedQuery);
    }).toList();
  }
}

