import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/core/theme/app_spacing.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/widgets/colored_icon_container.dart';
import 'package:tallee/presentation/widgets/tiles/text_icon_tile/player_tile.dart';

class GroupTile extends StatefulWidget {
  /// A tile widget that displays information about a group, including its name and members.
  /// - [group]: The group data to be displayed.
  /// - [isHighlighted]: Whether the tile should be highlighted.
  /// - [onTap]: Callback function to be executed when the tile is tapped.
  /// - [highlightedBorderColor]: Optional border color while [isHighlighted] is true.
  ///   Defaults to the group color.
  const GroupTile({
    super.key,
    required this.group,
    this.isHighlighted = false,
    this.onTap,
    this.highlightedBorderColor,
  });

  final Group group;
  final bool isHighlighted;
  final VoidCallback? onTap;
  final Color? highlightedBorderColor;

  @override
  State<GroupTile> createState() => _GroupTileState();
}

class _GroupTileState extends State<GroupTile> {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final description = widget.group.description;
    final formattedDate = widget.group.createdAt.toMediumDate(context);
    final groupColor = widget.group.color.colorValue(context);
    final borderColor = widget.highlightedBorderColor ?? groupColor;

    return GestureDetector(
      onTap: () {
        Haptics.selectionClick();
        if (widget.onTap != null) {
          widget.onTap!.call();
        }
      },
      child: AnimatedContainer(
        margin: AppSpacing.tileMargin,
        padding: AppSpacing.tilePadding,
        decoration: !widget.isHighlighted
            ? context.standardBoxDecoration
            : context.highlightedBoxDecoration.copyWith(
                border: Border.all(
                  color: borderColor,
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignCenter,
                ),
              ),
        duration: const Duration(milliseconds: 200),
        child: Column(
          spacing: 5,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title row
            Row(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Group icon
                ColoredIconContainer(icon: GROUP_ICON, color: groupColor),

                // Text content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    spacing: 3,
                    children: [
                      // Name row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Name
                          Flexible(
                            child: Text(
                              widget.group.name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),

                          // Member amount
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 8,
                            children: [
                              const Icon(Icons.group, size: 22),
                              Text(
                                '${widget.group.members.length}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      // Description or creation date
                      Text(
                        description.isNotEmpty
                            ? description
                            : '${loc.created_on} $formattedDate',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.talleeColors.hintColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Player
            Wrap(
              spacing: 12.0,
              runSpacing: 8.0,
              children: <Widget>[
                for (final member in [
                  ...widget.group.members,
                ]..sortByLowercaseName((m) => m.name))
                  PlayerTile(player: member),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
