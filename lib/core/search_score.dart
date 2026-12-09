import 'dart:math';

import 'package:rapidfuzz/rapidfuzz.dart';
import 'package:tallee/core/constants/constants.dart';

/// Numeric scores for the deterministic match types.
///
/// They are all above the 0-100 range of the fuzzy fallback so that correctly
/// typed matches always rank above fuzzy ones.
const double _exactScore = 104;
const double _prefixScore = 103;
const double _wordPrefixScore = 102;
const double _containsScore = 101;

/// Returns a fuzzy similarity score between [a] and [b] in the range 0-100.
///
/// Uses the best of the plain Levenshtein ratio, the token-sort ratio and the
/// token-set ratio (compared case-insensitively).
double _fuzzyScore(String a, String b) {
  if (a.isEmpty || b.isEmpty) return 0;

  final s1 = a.toLowerCase();
  final s2 = b.toLowerCase();

  return max(ratio(s1, s2), max(tokenSortRatio(s1, s2), tokenSetRatio(s1, s2)));
}

/// Returns the sortable match score of [query] against [field], or 0 if the
/// field does not match.
///
/// A correctly typed query always matches: exact, prefix, word prefix or substring. Only if none of
/// those apply, a fuzzy score is used as a fallback for typos.
double searchScore(String field, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return 0;

  final f = field.toLowerCase();

  if (f == q) return _exactScore;
  if (f.startsWith(q)) return _prefixScore;
  if (f.split(RegExp(r'\s+')).any((word) => word.startsWith(q))) {
    return _wordPrefixScore;
  }
  if (f.contains(q)) return _containsScore;

  final score = _fuzzyScore(f, q);
  return score >= FUZZY_SEARCH_THRESHOLD ? score : 0;
}
