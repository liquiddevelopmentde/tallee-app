import 'package:material_ui/material_ui.dart';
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
    required this.initialCriterion,
    this.onSortingUpdated,
  });

  final String title;
  final String? description;
  final SortCriterion initialCriterion;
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
    selectedCriterion = widget.initialCriterion;
    super.initState();
  }

  @override
  Widget build(BuildContext context) => CustomBottomSheet(
    title: widget.title,
    description: widget.description,
    child: RadioGroup<SortCriterion>(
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
              padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 14),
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

                        // Label
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text(item.toLocalizedString(context))],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Radio
                  Radio<SortCriterion>(
                    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                      if (states.contains(WidgetState.selected)) {
                        return context.talleeColors.textColor;
                      }
                      return context.talleeColors.hintColor;
                    }),
                    value: item,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );

  Future<void> handleCriterionSelection(SortCriterion? criterion) async {
    Haptics.selectionClick();
    if (criterion == selectedCriterion) return;

    setState(() => selectedCriterion = criterion!);
    widget.onSortingUpdated?.call(selectedCriterion);
  }
}
