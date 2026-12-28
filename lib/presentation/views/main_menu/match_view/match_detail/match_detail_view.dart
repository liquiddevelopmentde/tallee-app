import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/utils/navigation/route_names.dart';
import 'package:tallee/presentation/views/main_menu/match_view/create_match/create_match_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_detail/match_profile_body.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_result/match_result_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_share/match_share_view.dart';
import 'package:tallee/presentation/views/main_menu/player_group_view/player_view/player_detail_view.dart';
import 'package:tallee/presentation/widgets/dialog/custom_alert_dialog.dart';
import 'package:tallee/presentation/widgets/pull_down_menu/pull_down_menu_button.dart';

class MatchDetailView extends StatefulWidget {
  /// A view that displays the profile of a match
  /// - [match]: The match to display
  /// - [onMatchUpdate]: Callback to refresh the match list
  const MatchDetailView({
    super.key,
    required this.match,
    required this.onMatchUpdate,
  });

  /// The match to display
  final Match match;

  /// Callback to refresh the match list
  final VoidCallback onMatchUpdate;

  @override
  State<MatchDetailView> createState() => _MatchDetailViewState();
}

class _MatchDetailViewState extends State<MatchDetailView> {
  late final AppDatabase db;

  late Match match;

  @override
  void initState() {
    super.initState();
    db = context.read<AppDatabase>();
    match = widget.match;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: context.talleeColors.backgroundColor,
      appBar: AppBar(
        title: Text(loc.match),
        actions: [
          PullDownMenuButton(
            items: [
              PullDownMenuTile(
                icon: Icons.copy,
                label: loc.duplicate,
                onTap: duplicateMatch,
              ),
              PullDownMenuTile(
                icon: Icons.share,
                label: loc.share,
                onTap: shareMatch,
              ),
              PullDownMenuTile(
                icon: Icons.delete,
                label: loc.delete,
                isDestructive: true,
                onTap: confirmDeleteMatch,
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: MatchProfileBody(
          match: match,
          onEdit: editMatchNavigation,
          onEnterResults: () async {
            await Navigator.push(
              context,
              adaptivePageRoute(
                settings: const RouteSettings(name: RouteNames.matchResultView),
                fullscreenDialog: true,
                builder: (context) => MatchResultView(
                  match: match,
                  onWinnerChanged: () async {
                    widget.onMatchUpdate.call();
                    await updateScoresForCurrentMatch();
                  },
                ),
              ),
            );
          },
          onPlayerTap: (player) {
            Navigator.of(context).pushReplacement(
              adaptivePageRoute(
                settings: const RouteSettings(
                  name: RouteNames.playerDetailView,
                ),
                builder: (context) => PlayerDetailView(
                  player: player,
                  onPlayerUpdated: widget.onMatchUpdate,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void duplicateMatch() {
    Sentry.addBreadcrumb(
      Breadcrumb(
        category: 'match',
        message: 'Duplicate match',
        level: SentryLevel.info,
      ),
    );

    Navigator.of(context).push(
      adaptivePageRoute(
        settings: const RouteSettings(name: RouteNames.createMatchView),
        builder: (context) => CreateMatchView(
          matchToPrefill: templateMatch,
          onWinnerChanged: widget.onMatchUpdate,
          onMatchesUpdated: widget.onMatchUpdate,
        ),
      ),
    );
  }

  void shareMatch() {
    final loc = AppLocalizations.of(context);
    if (match.hasEnded) {
      Navigator.of(context).push(
        adaptivePageRoute(
          settings: const RouteSettings(name: RouteNames.matchShareView),
          builder: (context) => MatchShareView(match: match),
          fullscreenDialog: true,
        ),
      );
    } else {
      context.showSnackBar(message: loc.match_not_ended_share_warning);
    }
  }

  Future<void> confirmDeleteMatch() async {
    final loc = AppLocalizations.of(context);
    await showDialog<bool>(
      context: context,
      builder: (context) => CustomAlertDialog(
        title: '${loc.delete_match}?',
        content: Text(
          loc.this_cannot_be_undone,
          overflow: TextOverflow.visible,
        ),
        actions: [
          CustomDialogAction(
            onPressed: () => Navigator.of(context).pop(true),
            text: loc.delete,
            accent: ButtonAccent.destructive,
          ),
          CustomDialogAction(
            onPressed: () => Navigator.of(context).pop(false),
            buttonType: ButtonType.secondary,
            text: loc.cancel,
          ),
        ],
      ),
    ).then((confirmed) async {
      if (confirmed == true && mounted) {
        final success = await db.matchDao.deleteMatch(matchId: match.id);
        if (!mounted) return;
        if (!success) {
          context.showSnackBar(message: loc.error_deleting_match);
          return;
        }

        context.showSnackBar(message: loc.match_deleted);
        Navigator.pop(context);
        widget.onMatchUpdate.call();
      }
    });
  }

  /// Returns a copy of the current match without the previous match ID and
  /// scores, used as a template for duplicating a match.
  Match get templateMatch => Match(
    name: widget.match.name,
    game: widget.match.game,
    players: widget.match.players,
    group: widget.match.group,
    isTeamMatch: widget.match.isTeamMatch,
    notes: widget.match.notes,
    teams: widget.match.teams
        ?.map((t) => Team(name: t.name, color: t.color, members: t.members))
        .toList(),
  );

  /// Callback for when the match is updated in the edit view,
  /// updates the match in this view
  void onMatchUpdated(Match editedMatch) {
    setState(() {
      match = editedMatch;
    });
    widget.onMatchUpdate.call();
  }

  Future<void> updateScoresForCurrentMatch() async {
    final match = await db.matchDao.getMatchById(matchId: this.match.id);
    setState(() {
      this.match = match;
    });
  }

  /// Navigates to the edit match view
  void editMatchNavigation() {
    Navigator.push(
      context,
      adaptivePageRoute(
        settings: const RouteSettings(name: RouteNames.editMatchView),
        fullscreenDialog: true,
        builder: (context) => CreateMatchView(
          matchToPrefill: match,
          isEditMode: true,
          onMatchUpdated: onMatchUpdated,
        ),
      ),
    );
  }
}
