extension StringExtension on String {
  /// Maps lowercase letters with diacritics to their base letters.
  static const Map<String, String> _diacriticBaseLetters = {
    'à': 'a',
    'á': 'a',
    'â': 'a',
    'ã': 'a',
    'ä': 'a',
    'å': 'a',
    'æ': 'ae',
    'ç': 'c',
    'č': 'c',
    'ć': 'c',
    'è': 'e',
    'é': 'e',
    'ê': 'e',
    'ë': 'e',
    'ì': 'i',
    'í': 'i',
    'î': 'i',
    'ï': 'i',
    'ñ': 'n',
    'ń': 'n',
    'ò': 'o',
    'ó': 'o',
    'ô': 'o',
    'õ': 'o',
    'ö': 'o',
    'ø': 'o',
    'œ': 'oe',
    'š': 's',
    'ś': 's',
    'ß': 'ss',
    'ù': 'u',
    'ú': 'u',
    'û': 'u',
    'ü': 'u',
    'ý': 'y',
    'ÿ': 'y',
    'ž': 'z',
    'ź': 'z',
    'ż': 'z',
    'ł': 'l',
  };

  /// Compares this string with [other] alphabetically, ignoring
  /// upper-/lowercase and diacritics.
  int compareIgnoringCaseTo(String other) {
    final byBaseLetters = _sortKey.compareTo(other._sortKey);
    if (byBaseLetters != 0) return byBaseLetters;
    return toLowerCase().compareTo(other.toLowerCase());
  }

  /// Lowercase form of this string with diacritics folded to their base
  /// letters (e.g. "Ärger" → "arger").
  String get _sortKey {
    final buffer = StringBuffer();
    for (final char in toLowerCase().split('')) {
      // Skip combining diacritical marks of decomposed characters.
      final code = char.codeUnitAt(0);

      // Check if code is not in combined marks section
      if (code >= 0x0300 && code <= 0x036F) continue;
      buffer.write(_diacriticBaseLetters[char] ?? char);
    }
    return buffer.toString();
  }

  /// Sanitizes a string to be used as a filename.
  ///
  /// Replaces spaces with underscores, normalizes German umlauts,
  /// and removes any characters that are not alphanumeric, dots, underscores, or hyphens.
  /// If the resulting string is empty, returns the [fallback].
  String toSafeFilename({String fallback = 'match'}) {
    final sanitized = replaceAll(' ', '_')
        .replaceAll('ä', 'ae')
        .replaceAll('ö', 'oe')
        .replaceAll('ü', 'ue')
        .replaceAll('Ä', 'Ae')
        .replaceAll('Ö', 'Oe')
        .replaceAll('Ü', 'Ue')
        .replaceAll('ß', 'ss')
        .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '');

    return sanitized.isEmpty ? fallback : sanitized;
  }
}

/// Helper function that forwards compareIgnoringCaseTo as function instead of
/// string method.
int compareIgnoringCase(String a, String b) => a.compareIgnoringCaseTo(b);
