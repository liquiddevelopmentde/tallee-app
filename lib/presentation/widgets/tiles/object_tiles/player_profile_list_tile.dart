import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/extensions/extensions.dart';

class PlayerProfileListTile extends StatelessWidget {
  const PlayerProfileListTile({
    super.key,
    required this.title,
    required this.count,
    this.onTap,
  });

  final String title;
  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap == null
        ? null
        : () {
            HapticFeedback.selectionClick();
            onTap!();
          },
    child: Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(color: context.talleeColors.boxBorderColor),
      ),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          // Title
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
              style: TextStyle(
                fontSize: 14,
                color: context.talleeColors.textColor,
              ),
            ),
          ),

          // Count
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                count.toString(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                style: TextStyle(
                  fontSize: 12,
                  color: context.talleeColors.textColor.withAlpha(150),
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.people,
                size: 16,
                color: context.talleeColors.textColor.withAlpha(150),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
