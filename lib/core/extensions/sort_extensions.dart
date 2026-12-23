import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';

extension SortCriterionExtension on SortCriterion {
  IconData get icon {
    switch (this) {
      case SortCriterion.date:
        return Icons.calendar_month;
      case SortCriterion.name:
        return Icons.view_headline;
    }
  }

  String toLocalizedString(BuildContext context) {
    final loc = AppLocalizations.of(context);
    switch (this) {
      case SortCriterion.date:
        return loc.creation_date;
      case SortCriterion.name:
        return loc.name;
    }
  }
}

extension SortListExtension<T> on List<T> {
  /// Returns a sorted copy of this list.
  /// [SortCriterion.name] gets sorted ascending,
  /// [SortCriterion.date] gets sirted descending
  List<T> sortedBy({
    required SortCriterion criterion,
    required String Function(T) name,
    required DateTime Function(T) createdAt,
  }) => [...this]
    ..sort(
      (a, b) => switch (criterion) {
        SortCriterion.name => name(
          a,
        ).toLowerCase().compareTo(name(b).toLowerCase()),
        SortCriterion.date => createdAt(b).compareTo(createdAt(a)),
      },
    );
}
