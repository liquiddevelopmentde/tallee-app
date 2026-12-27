import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rate_my_app/rate_my_app.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:tallee/core/common.dart';
import 'package:tallee/core/constants/configs.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/search_score.dart';
import 'package:tallee/core/theme/app_colors.dart';
import 'package:tallee/core/theme/app_spacing.dart';
import 'package:tallee/data/db/database.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/utils/navigation/route_names.dart';
import 'package:tallee/presentation/utils/search_bar_scroll_listener.dart';
import 'package:tallee/presentation/views/main_menu/match_view/create_match/create_match_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_detail/match_detail_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_result/match_result_view.dart';
import 'package:tallee/presentation/widgets/app_skeleton.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/presentation/widgets/cards/text_chip.dart';
import 'package:tallee/presentation/widgets/custom_showcase_widget.dart';
import 'package:tallee/presentation/widgets/dialog/custom_alert_dialog.dart';
import 'package:tallee/presentation/widgets/empty_message.dart';
import 'package:tallee/presentation/widgets/text_input/custom_search_bar.dart';
import 'package:tallee/presentation/widgets/tiles/object_tiles/match_tile.dart';
import 'package:tallee/services/shared_preferences_service.dart';
import 'package:tallee/state/rate_dialog_provider.dart';
import 'package:tallee/state/search_provider.dart';
import 'package:tallee/state/showcase_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class MatchView extends StatefulWidget {
  /// A view that displays a list of matches
  const MatchView({super.key});

  @override
  State<MatchView> createState() => _MatchViewState();
}

class _MatchViewState extends State<MatchView> {
  late final AppDatabase db;
  late final SearchProvider searchProvider;
  late RateDialogProvider rateProvider;

  bool isLoading = true;

  /// Last known search mode, used to detect toggles in [handleSearchToggle]
  bool wasSearching = false;
  MatchFilter selectedFilter =
      SharedPreferencesService.matchFilter ?? MatchFilter.all;

  final GlobalKey matchViewCreateButtonKey = GlobalKey();
  final String matchViewCreateButtonIdentifier =
      'match_view_create_match_button';

  final String navbarMatchViewIdentifier = 'navbar_match_view';

  late final ShowcaseProvider showcaseProvider;

  TextEditingController searchBarController = TextEditingController();

  bool showSkeleton = true;

  /// Loaded matches from the database, initially filled with skeleton matches
  List<Match> allMatches = List.generate(
    4,
    (_) => Match(
      name: 'Skeleton match name',
      game: Game(
        name: 'Game name',
        ruleset: Ruleset.winner,
        color: AppColor.randomColor(),
      ),
      group: Group(
        name: 'Group name',
        members: List.filled(5, Player(name: 'Player')),
      ),
      players: [
        Player(name: 'Player'),
        Player(name: 'Player'),
        Player(name: 'Player'),
        Player(name: 'Player'),
        Player(id: 'mvp_id', name: 'Player'),
      ],
      scores: {'mvp_id': ScoreEntry(score: 1)},
      endedAt: DateTime.now(),
    ),
  );

  /// Matches based on the selected filter
  late List<Match> filteredMatches = [...allMatches];

  /// Matches based on the search query
  late List<Match> displayedMatches = [...allMatches];

  @override
  void initState() {
    super.initState();
    db = context.read<AppDatabase>();

    searchProvider = context.read<SearchProvider>();
    wasSearching = searchProvider.isSearching(MatchView);
    searchProvider.addListener(handleSearchToggle);

    rateProvider = context.read<RateDialogProvider>();
    rateProvider.addListener(handleRatingDialog);

    showcaseProvider = context.read<ShowcaseProvider>();

    loadMatches();

    if (showcaseProvider.hasSeen(navbarMatchViewIdentifier)) {
      handleShowcase(
        widgetKeys: [matchViewCreateButtonKey],
        identifiers: [matchViewCreateButtonIdentifier],
        showcaseProvider: showcaseProvider,
        context: context,
      );
    }
  }

  @override
  void dispose() {
    searchProvider.removeListener(handleSearchToggle);
    rateProvider.removeListener(handleRatingDialog);
    searchBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final searchProvider = context.read<SearchProvider>();

    // Reset filtered matches when search is disabled
    if (!searchProvider.isSearching(MatchView)) {
      applySearch('');
    }

    return Scaffold(
      backgroundColor: context.talleeColors.backgroundColor,
      resizeToAvoidBottomInset: false,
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
                    searchProvider.isSearching(MatchView) &&
                        searchProvider.isSearchBarVisible(MatchView)
                    ? Padding(
                        key: const ValueKey('match-searchbar-visible'),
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
                        key: ValueKey('match-searchbar-hidden'),
                      ),
              ),

              // Content
              Expanded(
                child: AppSkeleton(
                  enabled: showSkeleton && isLoading,
                  child: Column(
                    children: [
                      // Matches in db
                      if (allMatches.isNotEmpty) ...[
                        SingleChildScrollView(
                          padding: AppSpacing.filterRowPadding,
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            spacing: 5,
                            children: [
                              // All matches
                              TextChip(
                                text: loc.all,
                                onTap: () => applyFilter(MatchFilter.all),
                                activated: selectedFilter == MatchFilter.all,
                              ),

                              // Active matches
                              TextChip(
                                text: loc.active_matches,
                                onTap: () => applyFilter(MatchFilter.active),
                                activated: selectedFilter == MatchFilter.active,
                              ),

                              // Finished matches
                              TextChip(
                                text: loc.finished_matches,
                                onTap: () => applyFilter(MatchFilter.finished),
                                activated:
                                    selectedFilter == MatchFilter.finished,
                              ),

                              // Team matches
                              TextChip(
                                text: loc.team_matches,
                                onTap: () => applyFilter(MatchFilter.team),
                                activated: selectedFilter == MatchFilter.team,
                              ),

                              // To keep padding on the right side
                              const SizedBox(width: 5),
                            ],
                          ),
                        ),

                        // No matches in filter
                        if (filteredMatches.isEmpty)
                          Expanded(
                            child: EmptyViewMessage(
                              icon: Icons.filter_alt,
                              title: loc.no_results,
                              message:
                                  loc.there_is_no_match_matching_your_filter,
                              action: FloatingAnimatedButton(
                                compact: true,
                                text: loc.reset_filter,
                                type: ButtonType.tertiary,
                                textColor: AppColors.primaryColor,
                                onPressed: () => applyFilter(MatchFilter.all),
                              ),
                            ),
                          )
                        // No matches in search
                        else if (displayedMatches.isEmpty)
                          Expanded(
                            child: EmptyViewMessage(
                              icon: Icons.search,
                              title: loc.no_results,
                              message:
                                  loc.there_is_no_match_matching_your_search,
                            ),
                          )
                        // Normal matches
                        else
                          Expanded(
                            child: SearchBarScrollListener(
                              isSearchBarVisible: searchProvider
                                  .isSearchBarVisible(MatchView),
                              onVisibilityChanged: (visible) =>
                                  searchProvider.setSearchBarVisible(
                                    view: MatchView,
                                    visible: visible,
                                  ),
                              child: ListView.builder(
                                padding: AppSpacing.listViewPadding(context),
                                itemCount: displayedMatches.length,
                                itemBuilder: (context, index) => MatchTile(
                                  key: ValueKey(displayedMatches[index].id),
                                  width:
                                      MediaQuery.sizeOf(context).width *
                                      AppSpacing.contentWidthFactor,
                                  onTap: () async {
                                    if (isLoading) return;

                                    final match = displayedMatches[index];
                                    if (!match.hasEnded) {
                                      Navigator.push(
                                        context,
                                        adaptivePageRoute(
                                          settings: const RouteSettings(
                                            name: RouteNames.matchDetailView,
                                          ),
                                          builder: (context) => MatchDetailView(
                                            match: match,
                                            onMatchUpdate: () => loadMatches(
                                              showSkeleton: false,
                                            ),
                                          ),
                                        ),
                                      );
                                    } else {
                                      Navigator.push(
                                        context,
                                        adaptivePageRoute(
                                          fullscreenDialog: true,
                                          settings: const RouteSettings(
                                            name: RouteNames.matchResultView,
                                          ),
                                          builder: (context) => MatchResultView(
                                            match: match,
                                            onWinnerChanged: () => loadMatches(
                                              showSkeleton: false,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  match: displayedMatches[index],
                                ),
                              ),
                            ),
                          ),
                      ]
                      // No matches in db
                      else if (!isLoading)
                        Expanded(
                          child: EmptyViewMessage(
                            icon: MATCH_ICON,
                            spacing: 15,
                            title: loc.no_matches,
                            message: loc.no_matches_created_yet,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Create match button
          Positioned(
            bottom: AppSpacing.floatingButtonBottom(context),
            child: CustomShowcaseWidget(
              showcaseKey: matchViewCreateButtonKey,
              description: loc.showcase_match_view_create,
              disableBarrierInteraction: true,
              disposeOnTap: true,
              onTargetClick: () {
                navigateToCreateMatchView();
                showcaseProvider.markAsSeen('match_view_create_match_button');
              },
              tooltipPosition: TooltipPosition.top,
              targetBorderRadius: BorderRadius.circular(30),
              child: FloatingAnimatedButton(
                text: loc.create_match,
                icon: Icons.add,
                onPressed: () {
                  Navigator.push(
                    context,
                    adaptivePageRoute(
                      settings: const RouteSettings(
                        name: RouteNames.createMatchView,
                      ),
                      builder: (context) => CreateMatchView(
                        onWinnerChanged: loadMatches,
                        onMatchesUpdated: loadMatches,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void navigateToCreateMatchView() {
    Navigator.push(
      context,
      adaptivePageRoute(
        settings: const RouteSettings(name: RouteNames.createMatchView),
        builder: (context) => CreateMatchView(
          onWinnerChanged: loadMatches,
          onMatchesUpdated: loadMatches,
        ),
      ),
    );
  }

  /// Applies the passed [filter] and also applies the search query
  /// to the filteredMatches
  void applyFilter(MatchFilter filter) {
    switch (filter) {
      case MatchFilter.all:
        filteredMatches = [...allMatches];
      case MatchFilter.active:
        filteredMatches = allMatches.where((match) => !match.hasEnded).toList();
      case MatchFilter.finished:
        filteredMatches = allMatches.where((match) => match.hasEnded).toList();
      case MatchFilter.team:
        filteredMatches = allMatches
            .where((match) => match.isTeamMatch)
            .toList();
    }

    setState(() {
      selectedFilter = filter;
      displayedMatches = [...filteredMatches];
      applySearch(searchBarController.text);
    });

    SharedPreferencesService.matchFilter = filter;
  }

  void applySearch(String query) {
    setState(() {
      if (query.isEmpty) {
        displayedMatches = [...filteredMatches];
      } else {
        final List<({Match match, double score})> scoredMatches = [];

        for (final match in filteredMatches) {
          double maxScore = 0;

          // Check match name
          maxScore = max(maxScore, searchScore(match.name, query));

          // Check game name
          maxScore = max(maxScore, searchScore(match.game.name, query));

          // Check group name
          if (match.group != null) {
            maxScore = max(maxScore, searchScore(match.group!.name, query));
          }

          // Check player names
          for (final player in match.players) {
            maxScore = max(
              maxScore,
              searchScore('${player.name} #${player.nameCount}', query),
            );
          }

          // Check team names
          if (match.teams != null) {
            for (final team in match.teams!) {
              maxScore = max(maxScore, searchScore(team.name, query));
            }
          }

          if (maxScore >= FUZZY_SEARCH_THRESHOLD) {
            scoredMatches.add((match: match, score: maxScore));
          }
        }

        // Sort by score descending
        scoredMatches.sort((a, b) => b.score.compareTo(a.score));
        displayedMatches = scoredMatches.map((e) => e.match).toList();
      }
    });
  }

  void handleRatingDialog() {
    if (!mounted || !rateProvider.shouldShow) return;

    rateProvider.markAsShown();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) triggerRatingDialog();
    });
  }

  /// Triggers the rate dialog if the user has not rated the app yet and the conditions are met.
  Future<void> triggerRatingDialog() async {
    // show only in prod or dev
    if (IS_TEST_ENV) return;
    if (!RATE_MY_APP.shouldOpenDialog) return;

    final loc = AppLocalizations.of(context);
    bool? didUserLikeApp;

    await Future.delayed(const Duration(milliseconds: 500), () async {
      didUserLikeApp = await showPreRateDialog(loc);
    });

    switch (didUserLikeApp) {
      case null:
        await RATE_MY_APP.callEvent(RateMyAppEventType.laterButtonPressed);
      case true:
        if (mounted) unawaited(RATE_MY_APP.showStarRateDialog(context));
      case false:
        await RATE_MY_APP.callEvent(RateMyAppEventType.noButtonPressed);
        if (mounted) {
          await Future.delayed(
            const Duration(milliseconds: 500),
            () => showBadRatingDialog(loc),
          );
        }
    }
  }

  /// Shows a dialog to check for the users opinion on the app
  Future<bool?> showPreRateDialog(AppLocalizations loc) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => CustomAlertDialog(
          closeButtonColor: context.talleeColors.hintColor,
          showCloseButton: true,
          title: loc.do_you_like_the_app,
          content: Text(loc.feedback_info_text, overflow: TextOverflow.visible),
          actions: [
            CustomDialogAction(
              onPressed: () => Navigator.of(context).pop(true),
              accent: ButtonAccent.emphasized,
              text: loc.yes,
            ),
            CustomDialogAction(
              onPressed: () => Navigator.of(context).pop(false),
              text: loc.no,
            ),
          ],
        ),
      );

  /// Shows a dialog prompting the user to contact support via email if they are unsatisfied with the app.
  void showBadRatingDialog(AppLocalizations loc) {
    showDialog<bool>(
      context: context,
      builder: (context) => CustomAlertDialog(
        title: loc.unsatisfied,
        content: Text(
          loc.contact_us_through_mail,
          overflow: TextOverflow.visible,
        ),
        actions: [
          CustomDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
              launchUrl(Uri.parse('mailto:$LIQUID_CONTACT_EMAIL'));
            },
            text: loc.write_email,
          ),
          CustomDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            buttonType: ButtonType.secondary,
            text: loc.cancel,
          ),
        ],
      ),
    );
  }

  void handleSearchToggle() {
    if (!mounted) return;

    // Only the search bar visibility changed (scrolling or tab tap)
    if (searchProvider.isSearching(MatchView) == wasSearching) {
      setState(() {});
      return;
    }
    wasSearching = searchProvider.isSearching(MatchView);

    setState(() {
      if (!searchProvider.isSearching(MatchView)) {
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

  /// Loads the matches from the database and sorts them by creation date.
  void loadMatches({bool showSkeleton = true}) {
    this.showSkeleton = showSkeleton;
    setState(() => isLoading = true);

    Future.wait([
          db.matchDao.getAllMatches(includeDeletedPlayer: true),
          if (showSkeleton) Future.delayed(MINIMUM_SKELETON_DURATION),
        ])
        .then((results) {
          if (!mounted) return;

          final loadedMatches = results[0] as List<Match>;
          setState(() {
            allMatches = [...loadedMatches]
              ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
            filteredMatches = [...allMatches];

            searchBarController.text.isNotEmpty ||
                    selectedFilter != MatchFilter.all
                ? applyFilter(selectedFilter)
                : displayedMatches = [...allMatches];

            isLoading = false;
          });
        })
        .catchError((e, trace) {
          Sentry.captureException(e, stackTrace: trace);
          if (!mounted) return;
          setState(() => isLoading = false);
        });
  }
}
