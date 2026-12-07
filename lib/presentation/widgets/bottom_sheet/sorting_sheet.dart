import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/constants/value_constants.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/core/extensions/build_context_extensions.dart';
import 'package:tallee/core/extensions/sort_extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/widgets/bottom_sheet/custom_bottom_sheet.dart';

class SortingSheet extends StatefulWidget {
  const new({
    super.key,
    required this.title,
    required this.description,
    required this.initialCriterion,
    required this.initialDirection,
    this.onSortingUpdated,
  });

  final String title;
  final String description;
  final SortCriterion initialCriterion;
  final SortDirection initialDirection;
  final Function({
    required SortCriterion criterion,
    required SortDirection direction,
  })?
  onSortingUpdated;

  @override
  State<SortingSheet> createState() => _SortingSheetState();
}

class _SortingSheetState extends State<SortingSheet> {
  late SortCriterion selectedCriterion;
  late SortDirection selectedSortDirection;

  TextStyle get titleStyle =>
      const TextStyle(fontSize: 14, fontWeight: FontWeight.bold);

  @override
  void initState() {
    selectedCriterion = widget.initialCriterion;
    selectedSortDirection = widget.initialDirection;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return CustomBottomSheet(
      title: widget.title,
      description: widget.description,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          // Sort Criterion
          Text(loc.sort_by, style: titleStyle),
          RadioGroup<SortCriterion>(
            groupValue: selectedCriterion,
            onChanged: handleCriterionSelection,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemCount: SortCriterion.values.length,
              itemBuilder: (BuildContext context, int index) {
                final item = SortCriterion.values[index];
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => handleCriterionSelection(item),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 9,
                      horizontal: 14,
                    ),
                    decoration: context.standardBoxDecoration,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 12,
                      children: [
                        Expanded(
                          child: Row(
                            spacing: 12,
                            children: [
                              // Leading icon
                              Icon(item.icon),

                              // Label & optional subtitle
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.toLocalizedString(context)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Radio
                        Radio<SortCriterion>(
                          fillColor: WidgetStateProperty.resolveWith<Color>((
                            states,
                          ) {
                            if (states.contains(WidgetState.selected)) {
                              return context.talleeColors.textColor;
                            }
                            return context.talleeColors.hintColor;
                          }),
                          value: item,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Sort Direction
          Text(loc.sort_direction, style: titleStyle),
          RadioGroup<SortDirection>(
            groupValue: selectedSortDirection,
            onChanged: handleDirectionSelection,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemCount: SortDirection.values.length,
              itemBuilder: (BuildContext context, int index) {
                final direction = SortDirection.values[index];
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => handleDirectionSelection(direction),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 9,
                      horizontal: 14,
                    ),
                    decoration: context.standardBoxDecoration,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 12,
                      children: [
                        Expanded(
                          child: Row(
                            spacing: 12,
                            children: [
                              // Leading icon
                              Icon(direction.icon),

                              // Label & optional subtitle
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(direction.toLocalizedString(context)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Radio
                        Radio<SortDirection>(
                          fillColor: WidgetStateProperty.resolveWith<Color>((
                            states,
                          ) {
                            if (states.contains(WidgetState.selected)) {
                              return context.talleeColors.textColor;
                            }
                            return context.talleeColors.hintColor;
                          }),
                          value: direction,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> handleCriterionSelection(SortCriterion? criterion) async {
    Haptics.selectionClick();
    if (criterion == selectedCriterion) return;

    setState(() => selectedCriterion = criterion!);
    widget.onSortingUpdated?.call(
      criterion: selectedCriterion,
      direction: selectedSortDirection,
    );

    await Future.delayed(MINIMUM_SKELETON_DURATION).then((_) {
      if (!mounted) return;
      Navigator.of(context).pop();
    });
  }

  Future<void> handleDirectionSelection(SortDirection? value) async {
    Haptics.selectionClick();
    if (value == selectedSortDirection) return;

    setState(() => selectedSortDirection = value!);
    widget.onSortingUpdated?.call(
      criterion: selectedCriterion,
      direction: selectedSortDirection,
    );

    await Future.delayed(MINIMUM_SKELETON_DURATION).then((_) {
      if (!mounted) return;
      Navigator.of(context).pop();
    });
  }
}
