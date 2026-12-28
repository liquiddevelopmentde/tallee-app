import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/core/search_score.dart';
import 'package:tallee/core/theme/app_colors.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/name_display.dart';
import 'package:tallee/presentation/widgets/app_skeleton.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/presentation/widgets/text_input/custom_search_bar.dart';
import 'package:tallee/presentation/widgets/tiles/match_result_view/custom_radio_list_tile.dart';
import 'package:tallee/presentation/widgets/tiles/player_checkbox_tile.dart';
import 'package:tallee/presentation/widgets/tiles/text_icon_list_tile.dart';
import 'package:tallee/presentation/widgets/top_centered_message.dart';

class PlayerSelectionWidget extends StatefulWidget {
  /// A widget for selecting a single player.
  /// - [availablePlayers]: An optional list of players to choose from. If null, all players from the database are used.
  /// - [initialSelectedPlayer]: An optional player that should be pre-selected.
  /// - [onSingleChanged]: A callback function that is invoked whenever the selection changes. Can be null if the player is deselected.
  /// - [onPlayerCreated]: A callback function that is invoked when a player was created in this widget.
  const PlayerSelectionWidget.single({
    super.key,
    this.availablePlayers,
    this.initialSelectedPlayer,
    required this.onSingleChanged,
    this.onPlayerCreated,
  }) : mode = SelectionMode.single,
       initialSelectedPlayers = null,
       initialSelectedUnits = null,
       pairingEnabled = false,
       onMultipleChanged = null;

  /// A widget for selecting multiple players.
  /// - [availablePlayers]: An optional list of players to choose from. If null, all players from the database are used.
  /// - [initialSelectedPlayers]: An optional list of players that should be pre-selected.
  /// - [initialSelectedUnits]: An optional list of units that should be pre-selected.
  /// - [pairingEnabled]: Whether pairing mode is enabled for this widget.
  /// - [onMultipleChanged]: A callback function that is invoked whenever the selection changes.
  /// - [onPlayerCreated]: A callback function that is invoked when a player was created in this widget.
  const PlayerSelectionWidget.multiple({
    super.key,
    this.availablePlayers,
    this.initialSelectedPlayers,
    this.initialSelectedUnits,
    this.pairingEnabled = true,
    required this.onMultipleChanged,
    this.onPlayerCreated,
  }) : mode = SelectionMode.multiple,
       onSingleChanged = null,
       initialSelectedPlayer = null;

  final SelectionMode mode;

  /// An optional list of players to choose from. If null, all players from the database are used.
  final List<Player>? availablePlayers;

  final Player? initialSelectedPlayer;

  final Function(Player? player)? onSingleChanged;

  final List<Player>? initialSelectedPlayers;

  final List<Team>? initialSelectedUnits;

  final bool pairingEnabled;

  final Function(List<Player> players, List<Team> units)? onMultipleChanged;

  final VoidCallback? onPlayerCreated;

  @override
  State<PlayerSelectionWidget> createState() => _PlayerSelectionWidgetState();
}

class _PlayerSelectionWidgetState extends State<PlayerSelectionWidget> {
  late final AppDatabase db;
  bool isLoading = true;

  late Future<List<Player>> allPlayersFuture;

  List<Player> allPlayers = [];

  List<Player> suggestedPlayers = [];

  /// Single Selection
  Player? selectedPlayer;

  /// Multiple Selection
  List<Team> selectedUnits = [];

  /// Ids of the units displayed above the alphabetical list.
  final List<String> movedToTopUnitIds = [];

  List<Player> get selectedPlayers =>
      selectedUnits.expand((u) => u.members).toList();

  int get selectedPlayerCount => selectedPlayers.length;

  bool get isPairingMode => pairingSelection.isNotEmpty;
  final Set<String> pairingSelection = {};

  final TextEditingController searchBarController = TextEditingController();

  bool get isSearching => searchBarController.text.trim().isNotEmpty;

  bool get showsAddPlayerTile => isSearching;

  /// Approximate height of a player list item
  static const double _listItemHeight = 55;

  static const String _addPlayerTileKey = 'add-player-tile';

  late final List<Player> skeletonData = List.generate(
    widget.mode == SelectionMode.single ? 5 : 7,
    (_) => Player(name: 'Player 0'),
  );

  @override
  void dispose() {
    searchBarController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    db = context.read<AppDatabase>();
    suggestedPlayers = skeletonData;

    if (widget.mode == SelectionMode.single) {
      selectedPlayer = widget.initialSelectedPlayer;
    } else {
      if (widget.initialSelectedUnits != null) {
        selectedUnits = [...widget.initialSelectedUnits!];
      } else if (widget.initialSelectedPlayers != null) {
        selectedUnits = widget.initialSelectedPlayers!
            .map((p) => Team(name: '', members: [p]))
            .toList();
      }
    }

    if (widget.availablePlayers != null) {
      initializeWithAvailablePlayers();
    } else {
      suggestedPlayers = skeletonData;
      loadPlayerList();
    }
  }

  void initializeWithAvailablePlayers() {
    allPlayers = [...widget.availablePlayers!];
    allPlayers.sortByLowercaseName((player) => player.name);

    if (widget.mode == SelectionMode.single) {
      suggestedPlayers = [...allPlayers];
    } else {
      initializeMultipleSelection(allPlayers);
    }
    isLoading = false;
  }

  @override
  void didUpdateWidget(PlayerSelectionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.mode == SelectionMode.multiple) {
      // If the units were reset or changed from the parent view,
      // update the internal state accordingly.
      if (widget.initialSelectedUnits != oldWidget.initialSelectedUnits &&
          widget.initialSelectedUnits != null) {
        setState(() {
          selectedUnits = [...widget.initialSelectedUnits!];
          pinAllSelectedUnits();
          updateSuggestedPlayers();
        });
      }

      // If pairing was disabled, ensure we are not in pairing mode
      if (oldWidget.pairingEnabled && !widget.pairingEnabled) {
        setState(pairingSelection.clear);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final crossAxisAlignment = widget.mode == SelectionMode.single
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: context.standardBoxDecoration,
      child: Column(
        spacing: 10,
        crossAxisAlignment: crossAxisAlignment,
        children: [
          buildSearchBar(loc),

          Expanded(
            child: AppSkeleton(
              enabled: isLoading,
              child: Column(
                crossAxisAlignment: crossAxisAlignment,
                children: [
                  if (widget.mode == SelectionMode.multiple)
                    buildPairingHint(loc),

                  if (widget.mode == SelectionMode.multiple)
                    buildSelectionHeader(loc),

                  Expanded(child: buildSelectionArea(loc)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSearchBar(AppLocalizations loc) => CustomSearchBar(
    maxLength: MAX_PLAYER_NAME_LENGTH,
    controller: searchBarController,
    constraints: const BoxConstraints(maxHeight: 45, minHeight: 45),
    hintText: loc.search_for_players,
    onChanged: applySearchValue,
  );

  Widget buildSelectionArea(AppLocalizations loc) {
    final bool hasVisiblePlayers = widget.mode == SelectionMode.single
        ? suggestedPlayers.isNotEmpty
        : displayedRows.isNotEmpty;

    if (!hasVisiblePlayers && showsAddPlayerTile) {
      return Column(
        children: [
          buildAddPlayerTile(),
          Expanded(child: getMessageWidget(loc)),
        ],
      );
    }

    return Visibility(
      visible: hasVisiblePlayers,
      replacement: getMessageWidget(loc),
      child: widget.mode == SelectionMode.single
          ? buildSingleSelectionList()
          : buildMultipleSelectionList(),
    );
  }

  Widget buildSelectionHeader(AppLocalizations loc) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        Expanded(
          child: Text(
            loc.selected_players_count(selectedPlayerCount),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
        if (selectedPlayerCount > 0)
          CustomTextButton(
            text: loc.deselect_all,
            buttonStyle: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
            onPressed: deselectAll,
          ),
      ],
    ),
  );

  void applySearchValue(String value) {
    final query = value.trim();
    if (query.isEmpty) {
      setState(updateSuggestedPlayers);
      return;
    }

    final List<({Player player, double score})> scoredPlayers = [];

    for (final player in allPlayers) {
      final bool isSelected =
          widget.mode == SelectionMode.multiple &&
          selectedPlayers.any((p) => p.id == player.id);
      if (isSelected) continue;

      final score = searchScore(player.name, query);
      if (score >= FUZZY_SEARCH_THRESHOLD) {
        scoredPlayers.add((player: player, score: score));
      }
    }

    scoredPlayers.sort((a, b) => b.score.compareTo(a.score));
    setState(
      () => suggestedPlayers = scoredPlayers.map((e) => e.player).toList(),
    );
  }

  Widget buildPairingHint(AppLocalizations loc) => AnimatedSize(
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeInOutCubicEmphasized,
    alignment: Alignment.topLeft,
    child: AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: isPairingMode
          ? Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text.rich(
                TextSpan(
                  children: [
                    const WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: EdgeInsets.only(right: 5),
                        child: Icon(
                          Icons.link,
                          size: 16,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    TextSpan(text: loc.tap_another_player_to_create_a_pair),
                  ],
                ),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                  overflow: TextOverflow.visible,
                ),
              ),
            )
          : const SizedBox(width: double.infinity),
    ),
  );

  Widget buildSingleSelectionList() {
    final showAddPlayerTile = showsAddPlayerTile;
    final itemCount = suggestedPlayers.length + (showAddPlayerTile ? 1 : 0);

    return RadioGroup<Player?>(
      groupValue: selectedPlayer,
      onChanged: (value) {
        Haptics.selectionClick();
        setState(() => selectedPlayer = value);
        widget.onSingleChanged?.call(value);
      },
      child: ListView.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          if (index >= suggestedPlayers.length) return buildAddPlayerTile();

          final player = suggestedPlayers[index];
          return CustomRadioListTile<Player?>(
            content: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: buildUnitNameWidget(
                context,
                player,
                mainStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                countStyle: TextStyle(
                  fontSize: 16,
                  color: context.talleeColors.textColor.withAlpha(100),
                ),
              ),
            ),
            value: player,
            onContainerTap: (value) {
              setState(() {
                if (selectedPlayer == value) {
                  selectedPlayer = null;
                } else {
                  selectedPlayer = value;
                }
              });
              widget.onSingleChanged?.call(selectedPlayer);
            },
          );
        },
      ),
    );
  }

  Widget buildMultipleSelectionList() {
    final rows = displayedRows;
    final showAddPlayerTile = showsAddPlayerTile;
    final itemCount = rows.length + (showAddPlayerTile ? 1 : 0);

    return ListView.builder(
      itemCount: itemCount,
      findChildIndexCallback: (key) {
        if (key is! ValueKey<String>) return null;
        if (key.value == _addPlayerTileKey) {
          return showAddPlayerTile ? rows.length : null;
        }
        final index = rows.indexWhere(
          (row) => rowKeyFor(row.unit) == key.value,
        );
        return index == -1 ? null : index;
      },
      itemBuilder: (context, index) {
        if (index >= rows.length) return buildAddPlayerTile();

        final row = rows[index];
        final unit = row.unit;
        final isPair = unit.members.length > 1;
        final isPairingSelected = pairingSelection.contains(unit.id);

        return _AnimatedReorderItem(
          key: ValueKey(rowKeyFor(unit)),
          index: index,
          itemHeight: _listItemHeight,
          animate: !showsAddPlayerTile,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: PlayerCheckboxTile(
              unit: unit,
              checked: row.isSelected,
              highlighted: isPairingSelected,
              showLinkIcon: isPairingMode && !isPair && !isPairingSelected,
              onTileTap: () => onUnitTap(unit),
              onCheckboxChanged: (value) => onUnitCheckedChanged(unit, value),
              onLongPress: widget.pairingEnabled
                  ? () => onUnitLongPressed(unit)
                  : null,
            ),
          ),
        );
      },
    );
  }

  Widget buildAddPlayerTile() => Padding(
    key: const ValueKey(_addPlayerTileKey),
    padding: const EdgeInsets.only(bottom: 10),
    child: TextIconListTile(
      text: searchBarController.text.trim(),
      icon: Icons.add,
      onTileTap: () => addNewPlayerFromSearch(context: context),
    ),
  );

  String rowKeyFor(Team unit) =>
      unit.members.length > 1 ? unit.id : unit.members.first.id;

  /// The rows currently displayed in the player list
  List<({Team unit, bool isSelected})> get displayedRows {
    final rows = <({Team unit, bool isSelected})>[];
    final shownPairIds = <String>{};

    final pairByMemberId = <String, Team>{};
    for (final unit in selectedUnits) {
      if (unit.members.length > 1) {
        for (final member in unit.members) {
          pairByMemberId[member.id] = unit;
        }
      }
    }

    for (final player in suggestedPlayers) {
      final pair = pairByMemberId[player.id];
      if (pair != null) {
        if (shownPairIds.add(pair.id)) {
          rows.add((unit: pair, isSelected: true));
        }
        continue;
      }

      final selectedUnit = selectedUnitFor(player);
      rows.add((
        unit: selectedUnit ?? Team(name: '', members: [player]),
        isSelected: selectedUnit != null,
      ));
    }

    // Show selected pairs whose members are not part of the loaded player list
    // so they can still be deselected or unmerged.
    for (final unit in selectedUnits) {
      if (unit.members.length < 2 || shownPairIds.contains(unit.id)) continue;
      final isPartOfPlayerList = unit.members.any(
        (member) => allPlayers.any((player) => player.id == member.id),
      );
      if (!isPartOfPlayerList) rows.add((unit: unit, isSelected: true));
    }

    if (isSearching) {
      return rows.where((row) => !row.isSelected).toList();
    }

    if (movedToTopUnitIds.isEmpty) return rows;

    final movedToTopIndex = {
      for (var index = 0; index < movedToTopUnitIds.length; index++)
        movedToTopUnitIds[index]: index,
    };
    final originalIndex = {
      for (var index = 0; index < rows.length; index++)
        rows[index].unit.id: index,
    };

    rows.sort((a, b) {
      final aMovedToTop = movedToTopIndex[a.unit.id];
      final bMovedToTop = movedToTopIndex[b.unit.id];

      if (aMovedToTop != null && bMovedToTop != null) {
        return aMovedToTop.compareTo(bMovedToTop);
      }
      if (aMovedToTop != null) return -1;
      if (bMovedToTop != null) return 1;

      return originalIndex[a.unit.id]!.compareTo(originalIndex[b.unit.id]!);
    });

    return rows;
  }

  /// Returns the selected unit of a single player, if the player is selected.
  Team? selectedUnitFor(Player player) {
    for (final unit in selectedUnits) {
      if (unit.members.length == 1 && unit.members.first.id == player.id) {
        return unit;
      }
    }
    return null;
  }

  /// Moves [unitId] to the top of the list after a short delay so the
  /// checkmark is visible before the player slides up.
  void moveUnitToTopAfterDelay(String unitId) {
    Future.delayed(PLAYER_REORDER_DELAY, () {
      if (!mounted) return;
      if (movedToTopUnitIds.contains(unitId)) return;
      if (!selectedUnits.any((unit) => unit.id == unitId)) return;
      setState(() => movedToTopUnitIds.insert(0, unitId));
    });
  }

  void moveUnitToTopNow(String unitId) {
    movedToTopUnitIds
      ..remove(unitId)
      ..insert(0, unitId);
  }

  void pruneMovedToTopIds() {
    final selectedUnitIds = selectedUnits.map((unit) => unit.id).toSet();
    movedToTopUnitIds.removeWhere((id) => !selectedUnitIds.contains(id));
  }

  void pinAllSelectedUnits() {
    movedToTopUnitIds
      ..clear()
      ..addAll(selectedUnits.map((unit) => unit.id));
  }

  void onUnitTap(Team unit) {
    if (unit.members.length > 1) {
      unmergeUnit(unit);
      return;
    }

    final player = unit.members.first;
    if (isPairingMode && selectedUnitFor(player) != null) {
      if (pairingSelection.contains(unit.id)) {
        resetPairing();
      } else {
        handleParingSelection(unit);
      }
      return;
    }

    togglePlayerSelection(player);
  }

  void onUnitCheckedChanged(Team unit, bool value) {
    if (!value) {
      deselectUnit(unit);
      return;
    }

    if (unit.members.length > 1) return;
    selectPlayer(unit.members.first);
  }

  void onUnitLongPressed(Team unit) {
    if (unit.members.length > 1) {
      unmergeUnit(unit);
    } else {
      handleParingSelection(unit);
    }
  }

  void togglePlayerSelection(Player player) {
    final existingUnit = selectedUnitFor(player);
    if (existingUnit != null) {
      deselectUnit(existingUnit);
    } else {
      selectPlayer(player);
    }
  }

  void selectPlayer(Player player) {
    if (selectedUnitFor(player) != null) return;

    final unit = Team(name: '', members: [player]);

    Haptics.selectionClick();
    setState(() {
      selectedUnits.insert(0, unit);

      if (isPairingMode) {
        pairingSelection.add(unit.id);
        autoMergePairingSelection();
      }
    });

    widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);
    moveUnitToTopAfterDelay(unit.id);
  }

  void deselectUnit(Team unit) {
    Haptics.selectionClick();
    setState(() {
      selectedUnits.removeWhere((u) => u.id == unit.id);
      movedToTopUnitIds.remove(unit.id);
      pairingSelection.remove(unit.id);
    });

    widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);
  }

  void deselectAll() {
    if (selectedUnits.isEmpty) return;

    final previousUnits = [...selectedUnits];
    final previousMovedToTopIds = [...movedToTopUnitIds];

    setState(() {
      selectedUnits.clear();
      movedToTopUnitIds.clear();
      pairingSelection.clear();
    });
    widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);

    final loc = AppLocalizations.of(context);
    context.showSnackBar(
      message: loc.all_players_deselected,
      actionLabel: loc.undo,
      onActionTap: () => restoreSelection(previousUnits, previousMovedToTopIds),
    );
  }

  void restoreSelection(List<Team> units, List<String> movedToTopIds) {
    if (!mounted) return;

    setState(() {
      selectedUnits = [...units];
      movedToTopUnitIds
        ..clear()
        ..addAll(movedToTopIds);
      pairingSelection.clear();
    });
    widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);
  }

  void resetPairing() {
    setState(pairingSelection.clear);
  }

  void handleParingSelection(Team unit) {
    if (unit.members.length > 1) return;

    final existingUnit = selectedUnitFor(unit.members.first);
    final newUnit = existingUnit == null
        ? Team(name: '', members: [unit.members.first])
        : null;

    Haptics.selectionClick();
    setState(() {
      if (existingUnit == null) {
        // Long pressing an *unselected* player selects it and starts pairing.
        selectedUnits.insert(0, newUnit!);
        pairingSelection.add(newUnit.id);
      } else if (!pairingSelection.remove(existingUnit.id)) {
        pairingSelection.add(existingUnit.id);
      }
      if (pairingSelection.length == 2) autoMergePairingSelection();
    });

    if (newUnit != null) moveUnitToTopAfterDelay(newUnit.id);
    widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);
  }

  void autoMergePairingSelection() {
    if (pairingSelection.length != 2) return;

    final unitsToMerge = selectedUnits
        .where((u) => pairingSelection.contains(u.id))
        .toList();

    if (unitsToMerge.length != 2) return;

    final allMembers = unitsToMerge.expand((u) => u.members).toList();

    selectedUnits.removeWhere((u) => pairingSelection.contains(u.id));

    final pair = Team(
      name: allMembers.take(2).map((m) => m.name).join(' & '),
      members: allMembers.take(2).toList(),
    );
    selectedUnits.insert(0, pair);

    pairingSelection.clear();
    pruneMovedToTopIds();
    moveUnitToTopNow(pair.id);
    widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);
  }

  void unmergeUnit(Team unit) {
    if (unit.members.length < 2) return;

    setState(() {
      final index = selectedUnits.indexOf(unit);
      if (index == -1) return;

      selectedUnits.removeAt(index);
      final newUnits = unit.members
          .map((p) => Team(name: '', members: [p]))
          .toList();
      selectedUnits.insertAll(index, newUnits);
      pairingSelection.remove(unit.id);
      pruneMovedToTopIds();
      // Insert in reverse order to keep the members' order at the top.
      for (final newUnit in newUnits.reversed) {
        moveUnitToTopNow(newUnit.id);
      }

      widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);
    });
  }

  void loadPlayerList() {
    allPlayersFuture = Future.wait([
      db.playerDao.getAllPlayers(),
      Future.delayed(MINIMUM_SKELETON_DURATION),
    ]).then((results) => results[0] as List<Player>);

    allPlayersFuture.then((loadedPlayers) {
      if (!mounted) return;
      setState(() {
        if (widget.availablePlayers != null) {
          widget.availablePlayers!.sortByLowercaseName((p) => p.name);
          allPlayers = [...widget.availablePlayers!];
        } else {
          loadedPlayers.sortByLowercaseName((p) => p.name);
          allPlayers = [...loadedPlayers];
        }

        if (widget.mode == SelectionMode.single) {
          suggestedPlayers = [...allPlayers];
        } else {
          initializeMultipleSelection(allPlayers);
        }
        isLoading = false;
      });
    });
  }

  void initializeMultipleSelection(List<Player> players) {
    if (widget.initialSelectedUnits != null ||
        widget.initialSelectedPlayers != null) {
      final initialPlayers =
          widget.initialSelectedUnits?.expand((u) => u.members).toList() ??
          widget.initialSelectedPlayers!;

      if (widget.availablePlayers != null) {
        final validInitialPlayers = initialPlayers
            .where(
              (p) => widget.availablePlayers!.any(
                (available) => available.id == p.id,
              ),
            )
            .toList();

        if (widget.initialSelectedUnits != null) {
          selectedUnits = widget.initialSelectedUnits!
              .where(
                (u) => u.members.every(
                  (m) => widget.availablePlayers!.any(
                    (available) => available.id == m.id,
                  ),
                ),
              )
              .toList();
        } else {
          selectedUnits = validInitialPlayers
              .map((p) => Team(name: '', members: [p]))
              .toList();
        }
      } else {
        if (widget.initialSelectedUnits != null) {
          selectedUnits = widget.initialSelectedUnits!;
        } else {
          selectedUnits = initialPlayers
              .map((p) => Team(name: '', members: [p]))
              .toList();
        }
      }
    }
    pinAllSelectedUnits();
    updateSuggestedPlayers();
  }

  Future<void> addNewPlayerFromSearch({required BuildContext context}) async {
    final loc = AppLocalizations.of(context);

    final playerName = searchBarController.text.trim();
    final createdPlayer = Player(name: playerName);
    final success = await db.playerDao.addPlayer(player: createdPlayer);

    if (!success && context.mounted) {
      context.showSnackBar(message: loc.could_not_add_player(playerName));
      Haptics.errorNotification();
      return;
    }

    final players = await db.playerDao.getPlayersByName(name: playerName);
    // Collect updated player name counts
    final nameCounts = {for (final p in players) p.id: p.nameCount};

    applyNameCounts(nameCounts);
    handleSuccessfulPlayerCreation(
      createdPlayer.copyWith(nameCount: nameCounts[createdPlayer.id]),
    );

    if (!context.mounted) return;
    context.showSnackBar(message: loc.successfully_added_player(playerName));
    Haptics.successNotification();
  }

  /// Replace all players affected by name count changes with updated player objects.
  void applyNameCounts(Map<String, int> nameCounts) {
    if (nameCounts.isEmpty) return;

    // Helper function
    Player updateNameCount(Player player) {
      final nameCount = nameCounts[player.id];
      return nameCount == null || nameCount == player.nameCount
          ? player
          : player.copyWith(nameCount: nameCount);
    }

    // Update all player collections
    allPlayers = allPlayers.map(updateNameCount).toList();
    suggestedPlayers = suggestedPlayers.map(updateNameCount).toList();
    if (selectedPlayer != null) {
      selectedPlayer = updateNameCount(selectedPlayer!);
    }
    selectedUnits = selectedUnits
        .map(
          (unit) => unit.members.any((m) => nameCounts.containsKey(m.id))
              ? unit.copyWith(
                  members: unit.members.map(updateNameCount).toList(),
                )
              : unit,
        )
        .toList();
  }

  void handleSuccessfulPlayerCreation(Player player) {
    widget.onPlayerCreated?.call();
    if (widget.mode == SelectionMode.single) {
      selectedPlayer = player;
      widget.onSingleChanged?.call(player);
    } else {
      final unit = Team(name: '', members: [player]);
      selectedUnits.insert(0, unit);
      moveUnitToTopNow(unit.id);
      widget.onMultipleChanged?.call(selectedPlayers, selectedUnits);
    }
    allPlayers.add(player);
    allPlayers.sortByLowercaseName((p) => p.name);

    setState(() {
      searchBarController.clear();
      updateSuggestedPlayers();
    });
  }

  void updateSuggestedPlayers() {
    suggestedPlayers = [...allPlayers];
  }

  Widget getMessageWidget(AppLocalizations loc) {
    final content = getInfoContent(loc);

    return TopCenteredMessage(
      icon: content.icon,
      title: content.title,
      message: content.message,
      fullscreen: false,
    );
  }

  ({IconData icon, String title, String message}) getInfoContent(
    AppLocalizations loc,
  ) {
    // No players in db
    if (allPlayers.isEmpty) {
      return (
        icon: Icons.person_outline,
        title: loc.no_players,
        message: loc.no_players_created_yet,
      );
    }

    // Not found
    return (
      icon: Icons.search,
      title: loc.no_results,
      message: loc.no_players_found_with_that_name,
    );
  }
}

/// Animates a list item that changed its index, so it slides from its old
/// position to the new one.
class _AnimatedReorderItem extends StatefulWidget {
  const _AnimatedReorderItem({
    super.key,
    required this.index,
    required this.itemHeight,
    required this.animate,
    required this.child,
  });

  final int index;
  final double itemHeight;
  final bool animate;
  final Widget child;

  @override
  State<_AnimatedReorderItem> createState() => _AnimatedReorderItemState();
}

class _AnimatedReorderItemState extends State<_AnimatedReorderItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  double _startOffset = 0;

  @override
  void didUpdateWidget(covariant _AnimatedReorderItem oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.animate &&
        oldWidget.animate &&
        oldWidget.index != widget.index) {
      // Continue from the current visual position if moved before previous animation finished
      final remainingOffset = _startOffset * (1 - _animation.value);
      final renderBox = context.findRenderObject();
      final itemExtent = renderBox is RenderBox && renderBox.hasSize
          ? renderBox.size.height
          : widget.itemHeight;
      _startOffset =
          remainingOffset + (oldWidget.index - widget.index) * itemExtent;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _animation,
    builder: (context, child) => Transform.translate(
      offset: Offset(0, _startOffset * (1 - _animation.value)),
      // prevent tap on moving tile
      transformHitTests: false,
      child: child,
    ),
    child: widget.child,
  );
}
