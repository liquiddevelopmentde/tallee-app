import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:tallee/core/common.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/core/theme/app_spacing.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/utils/navigation/route_names.dart';
import 'package:tallee/presentation/views/main_menu/match_view/create_match/choose_game_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/create_match/choose_group_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/create_match/create_teams/create_teams_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_result/match_result_view.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/presentation/widgets/custom_adaptive_switch.dart';
import 'package:tallee/presentation/widgets/custom_showcase_widget.dart';
import 'package:tallee/presentation/widgets/custom_stepper.dart';
import 'package:tallee/presentation/widgets/date_picker/custom_date_picker.dart';
import 'package:tallee/presentation/widgets/player_selection_widget.dart';
import 'package:tallee/presentation/widgets/text_input/text_input_field.dart';
import 'package:tallee/presentation/widgets/tiles/choose_tile.dart';
import 'package:tallee/state/showcase_provider.dart';

class CreateMatchView extends StatefulWidget {
  /// A view that allows creating a new match
  /// - [onWinnerChanged]: Optional callback invoked when the winner is changed
  /// - [onMatchUpdated]: Optional callback invoked when the match is updated
  /// - [onMatchesUpdated]: Optional callback invoked when a new match is created
  /// - [isEditMode]: a bool which sets the view to edit mode
  /// - [matchToPrefill]: An optional match to prefill the fields
  const CreateMatchView({
    super.key,
    this.onWinnerChanged,
    this.onMatchUpdated,
    this.onMatchesUpdated,
    this.isEditMode = false,
    this.matchToPrefill,
  });

  final VoidCallback? onWinnerChanged;
  final void Function(Match)? onMatchUpdated;
  final VoidCallback? onMatchesUpdated;
  final bool isEditMode;
  final Match? matchToPrefill;

  @override
  State<CreateMatchView> createState() => _CreateMatchViewState();
}

class _CreateMatchViewState extends State<CreateMatchView> {
  late final AppDatabase db;

  /// Controller for the match name input field
  final TextEditingController matchNameController = TextEditingController();

  List<Group> groups = [];
  List<Player> players = [];
  List<Game> games = [];

  Group? selectedGroup;
  DateTime? selectedCreationDate;
  Game? selectedGame;
  int selectedLives = 3;
  bool isTeamMatch = false;
  List<Player> selectedPlayers = [];
  List<Team> selectedUnits = [];

  final GlobalKey createMatchViewMatchNameKey = GlobalKey();
  final String createMatchViewMatchNameIdentifier =
      'create_match_view_game_name';

  final GlobalKey createMatchViewMatchGameKey = GlobalKey();
  final String createMatchViewMatchGameIdentifier =
      'create_match_view_match_game';

  final GlobalKey createMatchViewSelectPlayersKey = GlobalKey();
  final String createMatchViewSelectPlayersIdentifier =
      'create_match_view_select_players';

  final GlobalKey createMatchViewCreateMatchKey = GlobalKey();
  final String createMatchViewCreateMatchIdentifier =
      'create_match_view_create_match';

  final String matchViewCreateButtonIdentifier =
      'match_view_create_match_button';

  late final ShowcaseProvider showcaseProvider;

  /// GlobalKey for ScaffoldMessenger to show snackbars
  final _scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  bool get isEditMode => widget.isEditMode;

  /// Whether a new match can be created.
  ///
  /// Returns true if:
  /// - a game is selected AND
  /// - there are at least two units (pairs or single players).
  bool get canCreateMatch {
    if (selectedGame == null) return false;

    final int unitsLength = selectedUnits.isNotEmpty
        ? selectedUnits.where((u) => u.members.isNotEmpty).length
        : selectedPlayers.length;

    return unitsLength > 1;
  }

  /// The name the match will be saved with. Falls back to hintText
  /// if no name was entered.
  String get effectiveMatchName {
    final name = matchNameController.text.trim();
    return name.isEmpty ? hintText : name;
  }

  bool get hasChangedName => widget.matchToPrefill!.name != effectiveMatchName;

  bool get hasChangedCreationDate =>
      selectedCreationDate != nullIfToday(widget.matchToPrefill!.createdAt);

  bool get hasChangedMatch {
    if (hasChangedName) return true;
    if (hasChangedCreationDate) return true;
    return false;
  }

  String get hintText {
    final loc = AppLocalizations.of(context);
    if (selectedGame != null) return selectedGame!.name;
    return loc.match_name;
  }

  @override
  void initState() {
    super.initState();
    db = context.read<AppDatabase>();

    matchNameController.addListener(() {
      setState(() {});
    });

    if (widget.matchToPrefill != null) {
      prefillMatchDetails();
    }
    loadData();

    showcaseProvider = context.read<ShowcaseProvider>();

    if (!isEditMode &&
        showcaseProvider.hasSeen(matchViewCreateButtonIdentifier)) {
      handleShowcase(
        widgetKeys: [
          createMatchViewMatchNameKey,
          createMatchViewMatchGameKey,
          createMatchViewSelectPlayersKey,
          createMatchViewCreateMatchKey,
        ],
        identifiers: [
          createMatchViewMatchNameIdentifier,
          createMatchViewMatchGameIdentifier,
          createMatchViewSelectPlayersIdentifier,
          createMatchViewCreateMatchIdentifier,
        ],
        showcaseProvider: showcaseProvider,
        context: context,
      );
    }
  }

  @override
  void dispose() {
    matchNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final viewTitle = isEditMode ? loc.edit_match : loc.create_new_match;

    return PopScope(
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) {
          try {
            ShowcaseView.get().dismiss();
          } catch (_) {}
        }
      },
      child: ScaffoldMessenger(
        key: _scaffoldMessengerKey,
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: context.talleeColors.backgroundColor,
          appBar: AppBar(title: Text(viewTitle)),
          body: SafeArea(
            maintainBottomViewPadding: true,
            minimum: AppSpacing.pagePadding,
            child: Column(
              spacing: 10,
              children: [
                // Match name input field.
                CustomShowcaseWidget(
                  showcaseKey: createMatchViewMatchNameKey,
                  description: loc.showcase_create_match_name,
                  child: TextInputField(
                    controller: matchNameController,
                    hintText: hintText,
                    maxLength: MAX_MATCH_NAME_LENGTH,
                  ),
                ),

                if (!isEditMode)
                  CustomShowcaseWidget(
                    showcaseKey: createMatchViewMatchGameKey,
                    description: loc.showcase_create_match_game,
                    child: ChooseTile(
                      title: loc.game,
                      trailing: selectedGame == null
                          ? Text(loc.none_group)
                          : Text(selectedGame!.name),
                      onPressed: () async => await onChoosingGame(),
                    ),
                  ),

                // Choose the default lives
                if (selectedGame != null &&
                    selectedGame!.ruleset.isLives &&
                    !isEditMode)
                  ChooseTile(
                    title: getLifeLabel(loc, selectedLives),
                    trailing: CustomStepper(
                      value: selectedLives,
                      onChanged: (int newValue) =>
                          setState(() => selectedLives = newValue),
                      minValue: 1,
                      maxValue: 99,
                    ),
                  ),

                // Group selection tile.
                if (!isEditMode)
                  ChooseTile(
                    title: loc.group,
                    trailing: selectedGroup == null
                        ? Text(loc.none_group)
                        : Text(selectedGroup!.name),
                    onPressed: () async => onChoosingGroup(),
                  ),

                // Creation date selection tile.
                if (isEditMode)
                  ChooseTile(
                    title: loc.creation_date,
                    trailing: selectedCreationDate == null
                        ? Text(loc.today)
                        : Text(selectedCreationDate!.toMediumDate(context)),
                    onPressed: () async => onCreationDateSelection(),
                  ),

                // Team match switch
                if (!isEditMode)
                  ChooseTile(
                    title: loc.team_match,
                    trailing: CustomAdaptiveSwitch(
                      padding: const EdgeInsets.symmetric(vertical: -15),
                      value: isTeamMatch,
                      onChanged: (value) => setState(() {
                        isTeamMatch = value;
                        // Always reset pairs to individual units when team match is active
                        // or when explicitly disabled, to ensure a clean state.
                        selectedUnits = selectedPlayers
                            .map((p) => Team(name: '', members: [p]))
                            .toList();
                      }),
                    ),
                  ),

                // Player selection widget or spacer in edit mode.
                if (!isEditMode)
                  CustomShowcaseWidget(
                    showcaseKey: createMatchViewSelectPlayersKey,
                    description: loc.showcase_create_match_players,
                    targetPadding: const EdgeInsets.only(top: 10),
                    child: Expanded(
                      child: PlayerSelectionWidget.multiple(
                        key: ValueKey(selectedGroup?.id ?? 'no_group'),
                        initialSelectedUnits: selectedUnits,
                        pairingEnabled: !isTeamMatch,
                        onPlayerCreated: () => widget.onMatchesUpdated?.call(),
                        onMultipleChanged: (players, units) {
                          setState(() {
                            selectedPlayers = players;
                            selectedUnits = units;
                            // Do not auto-enable team match.
                            // Pairs are handled internally via selectedUnits.
                            removeGroupWhenNoMemberLeft();
                          });
                        },
                      ),
                    ),
                  )
                else
                  const Spacer(),

                if (isEditMode)
                  // Edit match button
                  BottomAnimatedButton(
                    text: loc.save_changes,
                    onPressed: hasChangedMatch ? saveMatch : null,
                  )
                else
                  // Create match button
                  CustomShowcaseWidget(
                    showcaseKey: createMatchViewCreateMatchKey,
                    description: loc.showcase_create_match_button,
                    child: BottomAnimatedButton(
                      text: loc.create_match,
                      onPressed: canCreateMatch
                          ? () {
                              updateShowcase();
                              saveMatch();
                            }
                          : null,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void loadData() {
    Future.wait([
      db.groupDao.getAllGroups(),
      db.playerDao.getAllPlayers(),
      db.gameDao.getAllGames(),
    ]).then((result) async {
      groups = result[0] as List<Group>..sortByLowercaseName((g) => g.name);
      players = result[1] as List<Player>..sortByLowercaseName((p) => p.name);
      games = (result[2] as List<Game>)..sortByLowercaseName((g) => g.name);
    });
  }

  // If a match was provided to the view, this method prefills the input fields
  void prefillMatchDetails() {
    final Match match = widget.matchToPrefill!;

    setState(() {
      matchNameController.text = match.name;
      selectedPlayers = match.players;
      selectedGame = match.game;
      isTeamMatch = match.isTeamMatch;

      selectedCreationDate = nullIfToday(match.createdAt);

      if (match.isPairMatch) {
        selectedUnits = match.teams!;
      } else {
        selectedUnits = selectedPlayers
            .map((p) => Team(name: '', members: [p]))
            .toList();
      }

      if (match.group != null) {
        selectedGroup = match.group;
      }
    });
  }

  Future<void> onChoosingGame() async {
    final selectedGame = await Navigator.of(context).push(
      adaptivePageRoute(
        settings: const RouteSettings(name: RouteNames.chooseGameView),
        builder: (context) => ChooseGameView(
          games: games,
          initialSelectedGames: [?this.selectedGame],
        ),
      ),
    );
    setState(() => this.selectedGame = selectedGame);
  }

  Future<void> onChoosingGroup() async {
    final oldGroup = selectedGroup;
    final newGroup = await Navigator.of(context).push<Group?>(
      adaptivePageRoute(
        settings: const RouteSettings(name: RouteNames.chooseGroupView),
        builder: (context) =>
            ChooseGroupView(groups: groups, initialGroups: [?oldGroup]),
      ),
    );

    if (newGroup?.id == oldGroup?.id) return;

    setState(() {
      final List<Player> oldMembers = oldGroup?.members ?? [];
      final List<Player> newMembers = newGroup?.members ?? [];

      // 1. Determine which players were in the old group but are NOT in the new group.
      // These players should be removed.
      final playersToRemove = oldMembers
          .where((oldM) => !newMembers.any((newM) => newM.id == oldM.id))
          .toList();

      // 2. Process current units to remove those players and dissolve broken pairs.
      final List<Team> updatedUnits = [];
      for (final unit in selectedUnits) {
        final remainingMembers = unit.members
            .where((m) => !playersToRemove.any((p) => p.id == m.id))
            .toList();

        if (remainingMembers.isEmpty) {
          // All members of this unit were removed.
          continue;
        } else if (remainingMembers.length < unit.members.length) {
          // Unit was a pair, but some members were removed -> dissolve it.
          for (final p in remainingMembers) {
            updatedUnits.add(Team(name: '', members: [p]));
          }
        } else {
          // Unit remains intact.
          updatedUnits.add(unit);
        }
      }

      // 3. Add players from the new group who aren't already selected.
      final currentPlayers = updatedUnits.expand((u) => u.members).toList();
      for (final member in newMembers) {
        if (!currentPlayers.any((p) => p.id == member.id)) {
          updatedUnits.add(Team(name: '', members: [member]));
        }
      }

      selectedGroup = newGroup;
      selectedUnits = updatedUnits;
      selectedPlayers = selectedUnits.expand((u) => u.members).toList();
    });
  }

  Future<void> onCreationDateSelection() async {
    final selected = await CustomDatePicker.show<DateTime>(
      context: context,
      initialDate: selectedCreationDate ?? clock.now(),
      maxDate: clock.now(),
    );

    if (selected != null) {
      setState(() {
        selectedCreationDate = nullIfToday(selected);
      });
    }
  }

  // If none of the selected players are from the currently selected group,
  // the group is also deselected.
  Future<void> removeGroupWhenNoMemberLeft() async {
    if (selectedGroup == null) return;

    if (!selectedPlayers.any(
      (player) =>
          selectedGroup!.members.any((member) => member.id == player.id),
    )) {
      setState(() {
        selectedGroup = null;
      });
    }
  }

  /// Marks the identifiers as seen after the showcase is shown.
  void updateShowcase() {
    if (showcaseProvider.shouldShowShowcase(
      createMatchViewMatchNameIdentifier,
    )) {
      showcaseProvider.markAsSeen(createMatchViewMatchNameIdentifier);
      showcaseProvider.markAsSeen(createMatchViewMatchGameIdentifier);
      showcaseProvider.markAsSeen(createMatchViewSelectPlayersIdentifier);
      showcaseProvider.markAsSeen(createMatchViewCreateMatchIdentifier);
    }
  }

  /// Handles saving a new match or updating an existing match and shows an
  /// error message if not successful.
  ///
  /// Returns true if all database operations are successful, false otherwise.
  Future<bool> saveMatch() async {
    Match newMatch;
    bool success;

    if (isEditMode) {
      (newMatch: newMatch, success: success) = await handleMatchUpdate();
    } else {
      final hasPairs = selectedUnits.any((u) => u.isPair);
      newMatch = Match(
        name: effectiveMatchName,
        createdAt: selectedCreationDate,
        group: selectedGroup,
        players: selectedPlayers,
        isTeamMatch: isTeamMatch,
        teams: hasPairs ? selectedUnits : null,
        game: selectedGame!,
      );

      if (isTeamMatch) {
        // Will be saved in CreateTeamsView
        success = true;
      } else {
        success = await db.matchDao.addMatch(match: newMatch);
      }
    }

    handleSaveNavigation(success, newMatch);
    return success;
  }

  /// Handles navigation after saving a match.
  ///
  /// If the saving was successful, it triggers the callbacks and pops the view
  /// (edit mode) or navigates to the next step (create mode).
  /// If not, it shows a snackbar.
  void handleSaveNavigation(bool success, Match newMatch) {
    if (success) {
      if (isEditMode) {
        widget.onMatchUpdated?.call(newMatch);
        if (mounted) Navigator.of(context).pop();
      } else {
        widget.onMatchesUpdated?.call();
        if (mounted) navigateToNextView(newMatch);
      }
    } else {
      Haptics.errorNotification();
      if (!mounted) return;
      final loc = AppLocalizations.of(context);
      _scaffoldMessengerKey.showSnackBar(
        message: isEditMode
            ? loc.error_editing_match
            : loc.error_creating_match,
      );
    }
  }

  /// Navigates to the next view after a match was created.
  ///
  /// Team matches continue to [CreateTeamsView],
  /// all other matches go to [MatchResultView].
  void navigateToNextView(Match match) {
    if (isTeamMatch) {
      Navigator.push(
        context,
        adaptivePageRoute(
          settings: const RouteSettings(name: RouteNames.createTeamsView),
          builder: (context) => CreateTeamsView(
            match: match,
            previousMatch: widget.matchToPrefill,
            onWinnerChanged: widget.onWinnerChanged,
          ),
        ),
      );
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        adaptivePageRoute(
          settings: const RouteSettings(name: RouteNames.matchResultView),
          fullscreenDialog: true,
          builder: (context) => MatchResultView(
            match: match,
            onWinnerChanged: widget.onWinnerChanged,
            defaultLives: selectedLives,
          ),
        ),
        (route) => route.isFirst,
      );
    }
  }

  /// Handles updating an existing match in the database.
  /// Returns the success of the database operations and the new match.
  Future<({bool success, Match newMatch})> handleMatchUpdate() async {
    final oldMatch = widget.matchToPrefill!;
    var success = true;

    // Determine the new creation date:
    // - If user selected a specific date via date picker -> use that date
    // - If user didn't change the date AND the original match was created today -> keep original exact timestamp
    // - If user explicitly changed the date to "today" (from a non-today original) -> use current time (now)
    // Note: selectedCreationDate == null means "today" (see nullIfToday)
    final DateTime newCreatedAt;
    if (selectedCreationDate != null) {
      newCreatedAt = selectedCreationDate!;
    } else if (isToday(oldMatch.createdAt)) {
      newCreatedAt = oldMatch.createdAt;
    } else {
      newCreatedAt = clock.now();
    }

    DateTime? newEndedAt = oldMatch.endedAt;
    if (newEndedAt != null && newEndedAt.isBefore(newCreatedAt)) {
      newEndedAt = newCreatedAt;
    }

    final newMatch = oldMatch.copyWith(
      name: effectiveMatchName,
      createdAt: newCreatedAt,
      endedAt: newEndedAt,
    );

    if (hasChangedName) {
      success &= await db.matchDao.updateMatchName(
        matchId: oldMatch.id,
        name: newMatch.name,
      );
    }

    if (oldMatch.createdAt != newMatch.createdAt) {
      success &= await db.matchDao.updateMatchCreatedAt(
        matchId: oldMatch.id,
        createdAt: newMatch.createdAt,
      );
    }

    if (oldMatch.endedAt != newMatch.endedAt) {
      success &= await db.matchDao.updateMatchEndedAt(
        matchId: oldMatch.id,
        endedAt: newMatch.endedAt!,
      );
    }

    return (success: success, newMatch: newMatch);
  }

  /// Returns true if the given [date] is today.
  bool isToday(DateTime date) {
    final now = clock.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Returns null if the given [date] is today, otherwise returns the date.
  DateTime? nullIfToday(DateTime date) => isToday(date) ? null : date;
}
