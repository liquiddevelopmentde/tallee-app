import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/core/theme/app_colors.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/views/main_menu/player_group_view/group_view/group_view.dart';
import 'package:tallee/presentation/views/main_menu/player_group_view/player_view/player_view.dart';

class PlayerGroupView extends StatefulWidget {
  /// Shows the players and the groups in two tabs.
  const PlayerGroupView({super.key});

  @override
  State<PlayerGroupView> createState() => _PlayerGroupViewState();
}

class _PlayerGroupViewState extends State<PlayerGroupView>
    with SingleTickerProviderStateMixin {
  late final TabController tabController = TabController(
    length: 2,
    vsync: this,
  );

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(40, 8, 40, 12),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: context.talleeColors.onBoxColor,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: context.talleeColors.boxBorderColor),
            ),
            child: TabBar(
              controller: tabController,
              splashFactory: NoSplash.splashFactory,
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: AppColors.primaryColor,
              ),
              labelColor: Colors.black,
              unselectedLabelColor: context.talleeColors.textColor,
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              enableFeedback: false,
              onTap: (_) => Haptics.selectionClick(),
              tabs: [
                _EntityTab(icon: PLAYER_ICON, label: loc.players),
                _EntityTab(icon: GROUP_ICON, label: loc.groups),
              ],
            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: const [PlayerView(), GroupView()],
          ),
        ),
      ],
    );
  }
}

class _EntityTab extends StatelessWidget {
  /// A tab with an [icon] next to its [label].
  const _EntityTab({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Tab(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        Icon(icon, size: 18),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    ),
  );
}
