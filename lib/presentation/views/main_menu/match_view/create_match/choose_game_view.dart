import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/search_score.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/views/main_menu/game_view/create_game_view.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/presentation/widgets/empty_message.dart';
import 'package:tallee/presentation/widgets/text_input/custom_search_bar.dart';
import 'package:tallee/presentation/widgets/tiles/object_tiles/game_tile.dart';

class ChooseGameView extends StatefulWidget {
  /// A view that allows the user to choose a game from a list of available games
  /// - [games]: The list of available games
  /// - [initialSelectedGames]: The initially selected games
  /// - [onGamesUpdated]: Optional callback invoked when the games are updated
  /// - [enableMultiSelection]: An optional flag to enable multi-selection of games.
  /// - [allowCreation]: Allows creating a game in the view.
  /// - [description]: An optional description shown at the top
  const ChooseGameView({
    super.key,
    required this.games,
    this.initialSelectedGames,
    this.onGamesUpdated,
    this.enableMultiSelection = false,
    this.allowCreation = false,
    this.description,
  });

  final List<Game> games;
  final List<Game>? initialSelectedGames;
  final VoidCallback? onGamesUpdated;
  final bool enableMultiSelection;
  final bool allowCreation;
  final String? description;

  @override
  State<ChooseGameView> createState() => _ChooseGameViewState();
}

class _ChooseGameViewState extends State<ChooseGameView> {
  late final AppDatabase db;

  late List<(Game, int)> gameCounts = [];

  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  List<Game> games = [];
  late List<Game> filteredGames;
  late List<Game> selectedGames;

  Ruleset? get requiredRuleset {
    if (games.isEmpty) return null;

    final firstRuleset = games.first.ruleset;
    return games.every((game) => game.ruleset == firstRuleset)
        ? firstRuleset
        : null;
  }

  bool get isMultiSelect => widget.enableMultiSelection;

  @override
  void initState() {
    super.initState();

    db = context.read<AppDatabase>();
    fetchGameCounts();

    games = List.of(widget.games..sortByLowercaseName((g) => g.name));
    selectedGames = widget.initialSelectedGames ?? [];
    // Start with all games visible
    filteredGames = List<Game>.from(games);
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: context.talleeColors.backgroundColor,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(loc.choose_game),
        actions: [
          if (widget.allowCreation)
            HapticIconButton(
              icon: const Icon(Icons.add),
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  adaptivePageRoute<({Game? game})>(
                    builder: (_) => CreateGameView(
                      initialName: controller.text.trim(),
                      requiredRuleset: requiredRuleset,
                      onGameChanged: () => widget.onGamesUpdated?.call(),
                    ),
                  ),
                );
                final newGame = result?.game;
                if (newGame == null || !mounted) return;

                setState(() {
                  games.insert(0, newGame);
                  games.sort((a, b) => a.name.compareIgnoringCaseTo(b.name));
                  selectedGames = [newGame];

                  // Reset search bar
                  controller.clear();
                  focusNode.unfocus();
                  applySearchFilter('');
                });

                Future.delayed(OPEN_WITH_NAVIGATION_DELAY, () {
                  if (!context.mounted) return;
                  Navigator.of(context).pop(newGame);
                });
              },
            ),
        ],
      ),

      body: PopScope(
        // This fixes that the Android Back Gesture didn't return the
        // selectedGameIndex and therefore the selected Game wasn't saved
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) {
          if (didPop) {
            return;
          }
          Navigator.of(context).pop(popResult);
        },
        child: Column(
          spacing: 10,
          children: [
            // Description
            if (widget.description != null && games.isNotEmpty)
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 32),
                child: Text(
                  widget.description!,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.visible,
                  style: TextStyle(color: context.talleeColors.hintColor),
                ),
              ),

            // List
            Expanded(
              child: Column(
                children: [
                  if (games.isNotEmpty)
                    // Search Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CustomSearchBar(
                        focusNode: focusNode,
                        controller: controller,
                        hintText: loc.search_for_games,
                        onChanged: applySearchFilter,
                      ),
                    ),

                  // Game list
                  if (games.isEmpty)
                    // No games created
                    Expanded(
                      child: EmptyViewMessage(
                        icon: GAME_ICON,
                        title: loc.no_games,
                        message: loc.no_games_created_yet,
                      ),
                    )
                  else if (filteredGames.isEmpty)
                    // No games matching search query
                    Expanded(
                      child: EmptyViewMessage(
                        icon: GAME_ICON,
                        title: loc.no_results,
                        message: loc.there_are_no_games_matching_your_search,
                      ),
                    )
                  else
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.only(bottom: 25, top: 10),
                        itemCount: filteredGames.length,
                        itemBuilder: (BuildContext context, int index) {
                          final game = filteredGames[index];
                          return GameTile(
                            game: game,
                            isHighlighted: selectedGames.any(
                              (selected) => selected.id == game.id,
                            ),
                            onTap: () async {
                              setState(() {
                                if (selectedGames.contains(
                                  filteredGames[index],
                                )) {
                                  selectedGames.removeWhere(
                                    (group) =>
                                        group.id == filteredGames[index].id,
                                  );
                                } else {
                                  // In single select mode only allow one group
                                  if (!isMultiSelect) {
                                    selectedGames.clear();
                                  }
                                  selectedGames.add(filteredGames[index]);
                                }
                              });

                              // Navigate back to create match view instantly
                              if (!isMultiSelect) {
                                await Future.delayed(MINIMUM_SKELETON_DURATION)
                                    .then((_) {
                                      if (!context.mounted) return;
                                      Navigator.of(context).pop(
                                        selectedGames.isEmpty
                                            ? null
                                            : selectedGames.first,
                                      );
                                    });
                              }
                            },
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Object? get popResult {
    if (isMultiSelect) return selectedGames;
    return selectedGames.isEmpty ? null : selectedGames.first;
  }

  /// Fetches the usage count for all games and stores it in [gameCounts].
  Future<void> fetchGameCounts() async =>
      gameCounts = await db.gameDao.getAllGameCounts();

  /// Returns the number of matches that use the given [game].
  int getGameCount(Game game) => gameCounts
      .firstWhere((gc) => gc.$1.id == game.id, orElse: () => (game, 0))
      .$2;

  /// Applies the search filter to the games list based on [query].
  void applySearchFilter(String query) {
    if (query.isEmpty) {
      setState(() {
        filteredGames = List<Game>.from(games);
      });
      return;
    }

    setState(() {
      final List<({Game game, double score})> scoredGames = [];

      for (final game in games) {
        double maxScore = 0;

        // Check name
        maxScore = max(maxScore, searchScore(game.name, query));

        // Check description
        maxScore = max(maxScore, searchScore(game.description, query));

        if (maxScore >= FUZZY_SEARCH_THRESHOLD) {
          scoredGames.add((game: game, score: maxScore));
        }
      }

      // Sort by score descending
      scoredGames.sort((a, b) => b.score.compareTo(a.score));
      filteredGames = scoredGames.map((e) => e.game).toList();
    });
  }

  /// Re-applies the current filter after the underlying games list changed.
  void refreshFromSource() {
    applySearchFilter(controller.text);
  }
}
