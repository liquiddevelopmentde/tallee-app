import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/search_score.dart';
import 'package:tallee/core/theme/app_spacing.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/utils/navigation/route_names.dart';
import 'package:tallee/presentation/utils/search_bar_scroll_listener.dart';
import 'package:tallee/presentation/views/main_menu/player_group_view/group_view/create_group_view.dart';
import 'package:tallee/presentation/views/main_menu/player_group_view/group_view/group_detail_view.dart';
import 'package:tallee/presentation/widgets/app_skeleton.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/presentation/widgets/empty_message.dart';
import 'package:tallee/presentation/widgets/text_input/custom_search_bar.dart';
import 'package:tallee/presentation/widgets/tiles/object_tiles/group_tile.dart';
import 'package:tallee/state/search_provider.dart';
import 'package:tallee/state/sort_provider.dart';

class GroupView extends StatefulWidget {
  /// A view that displays a list of groups
  const GroupView({super.key});

  @override
  State<GroupView> createState() => _GroupViewState();
}

class _GroupViewState extends State<GroupView> {
  late final AppDatabase db;
  late final SearchProvider searchProvider;
  late final SortProvider sortProvider;

  /// Loaded groups from the database
  late List<Group> loadedGroups;

  /// Loading state
  bool isLoading = true;

  final TextEditingController searchBarController = TextEditingController();

  List<Group> allGroups = List.filled(
    7,
    Group(
      name: 'Skeleton Group',
      description: '',
      members: List.filled(4, Player(name: 'Skeleton')),
    ),
  );

  late List<Group> displayedGroups = [...allGroups];

  /// Last known search mode, used to detect toggles in [handleSearchToggle]
  bool wasSearching = false;

  @override
  void initState() {
    super.initState();
    db = context.read<AppDatabase>();
    searchProvider = context.read<SearchProvider>();
    sortProvider = context.read<SortProvider>();

    wasSearching = searchProvider.isSearching(GroupView);
    searchProvider.addListener(handleSearchToggle);
    sortProvider.addListener(applySorting);

    loadGroups();
  }

  @override
  void dispose() {
    searchProvider.removeListener(handleSearchToggle);
    sortProvider.removeListener(applySorting);
    searchBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final searchProvider = context.read<SearchProvider>();

    // Reset filtered groups when search is disabled
    if (!searchProvider.isSearching(GroupView)) {
      displayedGroups = [...allGroups];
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
                    searchProvider.isSearching(GroupView) &&
                        searchProvider.isSearchBarVisible(GroupView)
                    ? Padding(
                        key: const ValueKey('group-searchbar-visible'),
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
                        key: ValueKey('group-searchbar-hidden'),
                      ),
              ),

              // Content
              Expanded(
                child: AppSkeleton(
                  enabled: isLoading,
                  child: Center(
                    child:
                        // Groups
                        allGroups.isNotEmpty
                        ? displayedGroups.isEmpty
                              ?
                                // No filtered groups
                                SizedBox.expand(
                                  child: EmptyViewMessage(
                                    icon: Icons.search,
                                    title: loc.no_results,
                                    message: loc
                                        .there_is_no_group_matching_your_search,
                                  ),
                                )
                              // Groups list
                              : SizedBox.expand(
                                  child: SearchBarScrollListener(
                                    isSearchBarVisible: searchProvider
                                        .isSearchBarVisible(GroupView),
                                    onVisibilityChanged: (visible) =>
                                        searchProvider.setSearchBarVisible(
                                          view: GroupView,
                                          visible: visible,
                                        ),
                                    child: ListView.builder(
                                      padding: AppSpacing.listViewPadding(
                                        context,
                                      ),
                                      itemCount: displayedGroups.length,
                                      itemBuilder:
                                          (
                                            BuildContext context,
                                            int index,
                                          ) => GroupTile(
                                            key: ValueKey(
                                              displayedGroups[index].id,
                                            ),
                                            group: displayedGroups[index],
                                            onTap: () async => await Navigator.push(
                                              context,
                                              adaptivePageRoute(
                                                settings: const RouteSettings(
                                                  name: RouteNames
                                                      .groupDetailView,
                                                ),
                                                builder: (context) =>
                                                    GroupDetailView(
                                                      group:
                                                          displayedGroups[index],
                                                      onGroupUpdated:
                                                          loadGroups,
                                                    ),
                                              ),
                                            ),
                                          ),
                                    ),
                                  ),
                                )
                        : !isLoading
                        ?
                          // No groups in db
                          EmptyViewMessage(
                            icon: GROUP_ICON,
                            title: loc.no_groups,
                            message: loc.no_groups_created_yet,
                          )
                        : null,
                  ),
                ),
              ),
            ],
          ),
          // Outside the skeleton so it is not cross-faded on loading changes
          Positioned(
            bottom: AppSpacing.floatingButtonBottom(context),
            child: FloatingAnimatedButton(
              text: loc.create_group,
              icon: Icons.add,
              onPressed: () => Navigator.push(
                context,
                adaptivePageRoute(
                  settings: const RouteSettings(
                    name: RouteNames.createGroupView,
                  ),
                  builder: (context) => CreateGroupView(
                    onGroupChanged: loadGroups,
                    onPlayerCreated: loadGroups,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Filters the groups based on the search [query].
  void applySearch(String query) {
    if (!mounted) return;
    setState(() {
      if (query.isEmpty) {
        displayedGroups = [...allGroups];
      } else {
        final List<({Group group, double score})> scoredGroups = [];

        for (final group in allGroups) {
          double maxScore = 0;

          // Check group name
          maxScore = max(maxScore, searchScore(group.name, query));

          // Check member names
          for (final member in group.members) {
            maxScore = max(maxScore, searchScore(member.name, query));
          }

          if (maxScore >= FUZZY_SEARCH_THRESHOLD) {
            scoredGroups.add((group: group, score: maxScore));
          }
        }

        // Sort by score descending
        scoredGroups.sort((a, b) => b.score.compareTo(a.score));
        displayedGroups = scoredGroups.map((e) => e.group).toList();
      }
    });
  }

  void applySorting() {
    if (!mounted) return;
    setState(() {
      allGroups = allGroups.sortedBy(
        criterion: sortProvider.getSorting(GroupView),
        name: (g) => g.name,
        createdAt: (g) => g.createdAt,
      );
      searchBarController.text.isNotEmpty
          ? applySearch(searchBarController.text)
          : displayedGroups = List.from(allGroups);
    });
  }

  void handleSearchToggle() {
    if (!mounted) return;

    // Only the search bar visibility changed (scrolling or tab tap)
    if (searchProvider.isSearching(GroupView) == wasSearching) {
      setState(() {});
      return;
    }
    wasSearching = searchProvider.isSearching(GroupView);

    setState(() {
      if (!searchProvider.isSearching(GroupView)) {
        searchBarController.clear();
      } else {
        final scrollController = PrimaryScrollController.of(context);
        if (scrollController.hasClients) {
          scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        }
      }
    });
  }

  void loadGroups() {
    if (!mounted) return;
    setState(() => isLoading = true);

    Future.wait([
      db.groupDao.getAllGroups(),
      Future.delayed(MINIMUM_SKELETON_DURATION),
    ]).then((results) {
      if (!mounted) return;

      loadedGroups = results[0] as List<Group>;
      allGroups = List.from(loadedGroups);

      applySorting();
      setState(() => isLoading = false);
    });
  }
}
