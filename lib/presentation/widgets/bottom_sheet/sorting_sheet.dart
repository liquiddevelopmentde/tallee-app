import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/constants/value_constants.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/core/extensions/build_context_extensions.dart';
import 'package:tallee/core/extensions/sort_extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/presentation/widgets/bottom_sheet/custom_bottom_sheet.dart';

class SortingSheet extends StatefulWidget {
  const new({
    super.key,
    required this.title,
    this.description,
    required this.selectedCriterion,
    this.onSortingUpdated,
  });

  final String title;
  final String? description;
  final SortCriterion selectedCriterion;
  final void Function(SortCriterion criterion)? onSortingUpdated;

  @override
  State<SortingSheet> createState() => _SortingSheetState();
}

class _SortingSheetState extends State<SortingSheet> {
  late SortCriterion selectedCriterion;

  TextStyle get titleStyle =>
      const TextStyle(fontSize: 14, fontWeight: FontWeight.bold);

  @override
  void initState() {
    selectedCriterion = widget.selectedCriterion;
    super.initState();
  }

  @override
  Widget build(BuildContext context) => CustomBottomSheet(
    title: widget.title,
    description: widget.description,
    child: Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final crit in SortCriterion.values.reversed)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => handleCriterionSelection(crit),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 14,
                  ),
                  decoration: selectedCriterion == crit
                      ? context.highlightedBoxDecoration.copyWith(
                          color: Color.lerp(
                            context.talleeColors.backgroundColor,
                            context.talleeColors.textColor,
                            0.1,
                          ),
                        )
                      : context.standardBoxDecoration,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 12,
                    children: [
                      Icon(crit.icon, size: 28),
                      Text(
                        crit.toLocalizedString(context),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );

  Future<void> handleCriterionSelection(SortCriterion? criterion) async {
    Haptics.selectionClick();
    if (criterion == selectedCriterion) return;

    setState(() => selectedCriterion = criterion!);
    widget.onSortingUpdated?.call(selectedCriterion);

    await Future.delayed(MINIMUM_SKELETON_DURATION);
    if (!mounted) return;
    Navigator.pop(context);
  }
}
