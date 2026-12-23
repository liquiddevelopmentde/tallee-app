import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/extensions/extensions.dart';

export 'package:tallee/presentation/widgets/bottom_sheet/selection_sheet.dart';

/// Base layout for all modal bottom sheets in the app.
///
/// Renders a centered [title] and an optional [description] above [child].
/// Open a sheet with [CustomBottomSheet.show].
class CustomBottomSheet extends StatelessWidget {
  /// - [title]: The title shown on the top of the sheet
  /// - [description]: An optional description shown under the title
  /// - [child]: The content of the sheet
  const CustomBottomSheet({
    super.key,
    required this.title,
    this.description,
    required this.child,
  });

  final String title;
  final String? description;
  final Widget child;

  /// Opens [builder] in a modal bottom sheet with the app's default styling.
  ///
  /// Returns the value the sheet was popped with, if any.
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
  }) => showModalBottomSheet<T>(
    context: context,
    builder: builder,
    useSafeArea: true,
    showDragHandle: true,
    isScrollControlled: true,
    sheetAnimationStyle: const AnimationStyle(
      duration: Duration(milliseconds: 200),
      curve: Curves.easeInOutCubicEmphasized,
      reverseCurve: Curves.easeInOut,
      reverseDuration: Duration(milliseconds: 300),
    ),
  );

  @override
  Widget build(BuildContext context) => SafeArea(
    minimum: const EdgeInsets.only(right: 12, left: 12, bottom: 12),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 20,
      children: [
        // Title & description
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            spacing: 5,
            children: [
              // Title
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              // Description
              if (description != null)
                Text(
                  description!,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                  style: TextStyle(color: context.talleeColors.hintColor),
                ),
            ],
          ),
        ),

        // Content
        Flexible(child: child),
      ],
    ),
  );
}
