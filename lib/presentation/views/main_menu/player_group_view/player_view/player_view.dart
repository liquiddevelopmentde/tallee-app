import 'dart:math';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/build_context_extensions.dart';
import 'package:tallee/core/extensions/sort_extensions.dart';
import 'package:tallee/core/search_score.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/player.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/name_display.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/utils/navigation/route_names.dart';
import 'package:tallee/presentation/utils/search_bar_scroll_listener.dart';
import 'package:tallee/presentation/views/main_menu/player_group_view/player_view/player_detail_view.dart';
import 'package:tallee/presentation/widgets/app_skeleton.dart';
import 'package:tallee/presentation/widgets/colored_icon_container.dart';
import 'package:tallee/presentation/widgets/empty_message.dart';
import 'package:tallee/presentation/widgets/text_input/custom_search_bar.dart';
import 'package:tallee/state/search_provider.dart';
import 'package:tallee/state/sort_provider.dart';

class PlayerView extends StatefulWidget {
  const new({super.key});

  @override
  State<PlayerView> createState() => _PlayerViewState();
}

class _PlayerViewState extends State<PlayerView> {
  late final AppDatabase db;
  late final SearchProvider searchProvider;
  late final SortProvider sortProvider;

  bool isLoading = false;
  late TextEditingController searchBarController;

  List<Player> allPlayers = List.filled(
    10,
    Player(name: 'Player', description: 'Skeleton description'),
  );
  late List<Player> displayedPlayers = List.from(allPlayers);

  @override
  initState() {
    super.initState();
    db = context.read<AppDatabase>();
    searchProvider = context.read<SearchProvider>();
    sortProvider = context.read<SortProvider>();
    searchBarController = TextEditingController();

    loadPlayers();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    // Reset filtered players when search is disabled
    if (!searchProvider.isSearching(PlayerView)) {
      displayedPlayers = [...allPlayers];
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.talleeColors.backgroundColor,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              // Searchbar
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  final curvedAnimation = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                    reverseCurve: Curves.easeInCubic,
                  );

                  return ClipRect(
                    child: SizeTransition(
                      sizeFactor: curvedAnimation,
                      alignment: Alignment.topCenter,
                      child: FadeTransition(
                        opacity: curvedAnimation,
                        child: child,
                      ),
                    ),
                  );
                },
                child:
                    searchProvider.isSearching(PlayerView) &&
                        searchProvider.isSearchBarVisible(PlayerView)
                    ? Padding(
                        key: const ValueKey('player-searchbar-visible'),
                        padding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                          bottom: 10,
                        ),
                        child: CustomSearchBar(
                          controller: searchBarController,
                          hintText: '',
                          trailingButtonShown:
                              searchBarController.text.isNotEmpty,
                          onTrailingButtonPressed: () {
                            searchBarController.clear();
                            setState(() {
                              applySearch('');
                            });
                          },
                          onChanged: (value) {
                            setState(() {
                              applySearch(value);
                            });
                          },
                        ),
                      )
                    : const SizedBox.shrink(
                        key: ValueKey('player-searchbar-hidden'),
                      ),
              ),

              // Content
              Expanded(
                child: AppSkeleton(
                  enabled: isLoading,
                  child: Center(
                    child:
                        // Players
                        allPlayers.isNotEmpty
                        ? displayedPlayers.isEmpty
                              ?
                                // No filtered player
                                SizedBox.expand(
                                  child: EmptyViewMessage(
                                    icon: Icons.search,
                                    title: loc.no_results,
                                    message: loc
                                        .there_is_no_group_matching_your_search,
                                  ),
                                )
                              // Player list
                              : SizedBox.expand(
                                  child: SearchBarScrollListener(
                                    isSearchBarVisible: searchProvider
                                        .isSearchBarVisible(PlayerView),
                                    onVisibilityChanged: (visible) =>
                                        searchProvider.setSearchBarVisible(
                                          view: PlayerView,
                                          visible: visible,
                                        ),
                                    child: GridView.builder(
                                      padding: EdgeInsets.only(
                                        left: 10,
                                        right: 10,
                                        bottom:
                                            MediaQuery.viewPaddingOf(context)
                                                .bottom +
                                            10,
                                      ),
                                      itemCount: displayedPlayers.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                            final player =
                                                displayedPlayers[index];
                                            return PlayerTile(
                                              key: ValueKey(player.id),
                                              player: player,
                                              onTap: () async =>
                                                  await Navigator.push(
                                                    context,
                                                    adaptivePageRoute(
                                                      settings:
                                                          const RouteSettings(
                                                            name: RouteNames
                                                                .playerDetailView,
                                                          ),
                                                      builder: (context) =>
                                                          PlayerDetailView(
                                                            player: player,
                                                          ),
                                                    ),
                                                  ),
                                            );
                                          },
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            mainAxisSpacing: 10,
                                            crossAxisSpacing: 10,
                                            crossAxisCount: 2,
                                            mainAxisExtent:
                                                MediaQuery.textScalerOf(context)
                                                    .scale(120),
                                          ),
                                    ),
                                  ),
                                )
                        : !isLoading
                        ?
                          // No player in db
                          EmptyViewMessage(
                            icon: PLAYER_ICON,
                            title: loc.no_players,
                            message: loc.no_players_created_yet,
                          )
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> loadPlayers() async {
    setState(() => isLoading = true);

    final (loadedPlayers, _) = await (
      db.playerDao.getAllPlayers(),
      Future.delayed(MINIMUM_SKELETON_DURATION),
    ).wait;

    allPlayers = loadedPlayers;
    applySorting();

    if (!mounted) return;
    setState(() => isLoading = false);
  }

  /// Filters the players based on the search [query].
  void applySearch(String query) {
    if (!mounted) return;
    setState(() {
      if (query.isEmpty) {
        displayedPlayers = [...allPlayers];
      } else {
        final List<({Player player, double score})> scoredPlayers = [];

        for (final player in allPlayers) {
          double maxScore = 0;

          // Check player name
          maxScore = max(maxScore, searchScore(player.name, query));

          if (maxScore >= FUZZY_SEARCH_THRESHOLD) {
            scoredPlayers.add((player: player, score: maxScore));
          }
        }

        // Sort by score descending
        scoredPlayers.sort((a, b) => b.score.compareTo(a.score));
        displayedPlayers = scoredPlayers.map((e) => e.player).toList();
      }
    });
  }

  void applySorting() {
    if (!mounted) return;
    setState(() {
      allPlayers = allPlayers.sortedBy(
        criterion: sortProvider.getSorting(PlayerView),
        name: (g) => g.name,
        createdAt: (g) => g.createdAt,
      );
      searchBarController.text.isNotEmpty
          ? applySearch(searchBarController.text)
          : displayedPlayers = List.from(allPlayers);
    });
  }
}

class PlayerTile extends StatelessWidget {
  /// A grid tile showing a player's name and a one-line description.
  /// The content is centered, so tiles without a description don't look empty.
  /// - [player]: The player to display.
  /// - [onTap]: Callback invoked when the tile is tapped.
  const PlayerTile({super.key, required this.player, this.onTap});

  final Player player;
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: context.standardBoxDecoration,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const ColoredIconContainer(icon: PLAYER_ICON, containerSize: 55),
          const SizedBox(height: 5),

          // Name
          buildUnitNameWidget(
            context,
            player,
            mainStyle: const TextStyle(fontWeight: FontWeight.bold),
            countStyle: TextStyle(color: context.talleeColors.hintColor),
          ),

          // Description
          if (player.description.isNotEmpty)
            Text(
              player.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: context.talleeColors.hintColor,
                fontSize: 12,
              ),
            ),
        ],
      ),
    ),
  );
}
