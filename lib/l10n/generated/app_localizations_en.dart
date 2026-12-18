// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get active_matches => 'Active Matches';

  @override
  String get add_team => 'Add Team';

  @override
  String get add_to_favourites => 'Add to favourites';

  @override
  String get all => 'All';

  @override
  String get all_players => 'All players';

  @override
  String get all_players_associated => 'All players successfully associated';

  @override
  String get all_players_selected => 'All players selected';

  @override
  String get all_time => 'All time';

  @override
  String get app_name => 'Tallee';

  @override
  String get ascending => 'Ascending';

  @override
  String get associate_game => 'Associate Game';

  @override
  String get associate_group => 'Associate Group';

  @override
  String get associate_players => 'Associate Players';

  @override
  String get average_score => 'Average score';

  @override
  String get average_time => 'Average time';

  @override
  String get best_player => 'Best Player';

  @override
  String get best_score => 'Best score';

  @override
  String get camera_error => 'An error occurred while accessing the camera.';

  @override
  String get camera_permission_denied =>
      'Camera permission is required to scan QR codes. Please allow camera access in your device settings.';

  @override
  String get camera_unsupported =>
      'Scanning QR codes is not supported on this device.';

  @override
  String get cancel => 'Cancel';

  @override
  String get choose_color_description => 'Choose the color for your game.';

  @override
  String get choose_date_range => 'Choose date range';

  @override
  String get choose_game => 'Choose Game';

  @override
  String get choose_group => 'Choose Group';

  @override
  String get choose_match_file => 'Choose Match File';

  @override
  String get choose_other_file => 'Please choose another file.';

  @override
  String get choose_ruleset_description =>
      'Choose the ruleset you want to play with.';

  @override
  String get choose_scopes => 'Choose Scopes';

  @override
  String get choose_timeframes => 'Choose Timeframes';

  @override
  String get choose_types => 'Choose Types';

  @override
  String get choose_where_to_save => 'Choose where to save your match:';

  @override
  String get close => 'Close';

  @override
  String get code_copied => 'Code copied to clipboard';

  @override
  String get code_pasted_from_clipboard => 'Code pasted from clipboard';

  @override
  String get color => 'Color';

  @override
  String get color_blue => 'Blue';

  @override
  String get color_green => 'Green';

  @override
  String get color_orange => 'Orange';

  @override
  String get color_pink => 'Pink';

  @override
  String get color_purple => 'Purple';

  @override
  String get color_red => 'Red';

  @override
  String get color_teal => 'Teal';

  @override
  String get color_yellow => 'Yellow';

  @override
  String get confirm => 'Confirm';

  @override
  String get contact_us_through_mail =>
      'Feel free to contact us via email directly so we can solve your problem!';

  @override
  String get continue_ => 'Continue';

  @override
  String get contribute => 'Contribute';

  @override
  String get contribute_description =>
      'Tallee is developed openly. Click here to go to the repository to report bugs, suggest features or contribute code yourself.';

  @override
  String get copy_code => 'Copy Code';

  @override
  String could_not_add_player(String playerName) {
    return 'Could not add player $playerName';
  }

  @override
  String get create_as_new => 'Create as new';

  @override
  String get create_game => 'Create Game';

  @override
  String get create_group => 'Create Group';

  @override
  String get create_match => 'Create Match';

  @override
  String get create_new_group => 'Create new group';

  @override
  String get create_new_match => 'Create new match';

  @override
  String get create_statistic => 'Create statistic';

  @override
  String get create_teams => 'Create teams';

  @override
  String get created_on => 'Created on';

  @override
  String get creation_date => 'Creation date';

  @override
  String get custom => 'Custom';

  @override
  String get danger_zone => 'Danger Zone';

  @override
  String get data_backup => 'Data & Backup';

  @override
  String get data_successfully_deleted => 'Data successfully deleted';

  @override
  String get data_successfully_exported => 'Data successfully exported';

  @override
  String get data_successfully_imported => 'Data successfully imported';

  @override
  String get data_transfer => 'Data Transfer';

  @override
  String get data_transfer_description =>
      'Export and import all your games, players, groups, game templates, and statistics into a file. This serves as a backup or to transfer data to a new device. To share your games with friends, open a game and select \"Share\".';

  @override
  String days_ago(Object count) {
    return '$count days ago';
  }

  @override
  String get delete => 'Delete';

  @override
  String get delete_all_data => 'Delete all data';

  @override
  String get delete_app_data_description =>
      'Permanently delete all app data. This action is irreversible.';

  @override
  String get delete_game => 'Delete Game';

  @override
  String delete_game_with_matches_warning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return 'If you delete this game template, $_temp0 using this game template will also be deleted.';
  }

  @override
  String get delete_group => 'Delete Group';

  @override
  String get delete_group_warning_details =>
      'This action cannot be undone. The group will be removed from all games, but members will remain assigned to the game.';

  @override
  String get delete_match => 'Delete Match';

  @override
  String get delete_player => 'Delete player?';

  @override
  String get delete_player_warning_details =>
      'This action cannot be undone. Deleted players will still appear in past matches and be included in statistics.';

  @override
  String delete_player_warning_groups_deleted(int count, String groups) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The following groups will also be deleted because otherwise only one member would remain in each: $groups',
      one:
          'The group \"$groups\" will also be deleted, because otherwise only one member would remain.',
    );
    return '$_temp0';
  }

  @override
  String get delete_statistic => 'Delete statistic';

  @override
  String get deleted => 'Deleted';

  @override
  String get descending => 'Descending';

  @override
  String get description => 'Description';

  @override
  String get do_you_like_the_app => 'Do you like the app?';

  @override
  String get dont_update => 'Don\'t update';

  @override
  String get drag_to_set_placement => 'Drag to set placement';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get edit_game => 'Edit Game';

  @override
  String get edit_group => 'Edit Group';

  @override
  String get edit_match => 'Edit Match';

  @override
  String get edit_player => 'Edit player';

  @override
  String get email => 'Email address';

  @override
  String get enable => 'Enable';

  @override
  String get end_match => 'End Match';

  @override
  String get enter_results => 'Enter Results';

  @override
  String get error_creating_game => 'Error creating game, please try again';

  @override
  String get error_creating_group =>
      'Error while creating group, please try again';

  @override
  String get error_creating_match =>
      'Error while creating match, please try again';

  @override
  String get error_deleting_data =>
      'Error while deleting data, please try again';

  @override
  String get error_deleting_game =>
      'Error while deleting game, please try again';

  @override
  String get error_deleting_group =>
      'Error while deleting group, please try again';

  @override
  String get error_deleting_match =>
      'Error while deleting match, please try again';

  @override
  String get error_editing_game => 'Error while editing game, please try again';

  @override
  String get error_editing_group =>
      'Error while editing group, please try again';

  @override
  String get error_editing_match =>
      'Error while editing match, please try again';

  @override
  String get error_editing_player =>
      'Error while editing player, please try again';

  @override
  String error_loading_match(String error) {
    return 'Error loading match: $error';
  }

  @override
  String get error_reading_file => 'Error reading file';

  @override
  String get error_report_hint =>
      'Please describe the steps leading up to the error and how it appeared';

  @override
  String get error_report_info_text =>
      'Reporting an error helps us identify and fix problems in Tallee!';

  @override
  String get error_saving_results => 'Error saving results, please try again.';

  @override
  String get error_sending_feedback =>
      'Feedback could not be sent. Please try again.';

  @override
  String get error_while_processing_file_try_again =>
      'Error while processing file. Please try again.';

  @override
  String expires_in(String time) {
    return 'Expires in $time';
  }

  @override
  String get export_canceled => 'Export canceled';

  @override
  String get export_data => 'Export data';

  @override
  String get favourites => 'Favourites';

  @override
  String get feedback_and_contribution => 'Shape Tallee';

  @override
  String get feedback_hint => 'Your message or feedback';

  @override
  String get feedback_info_text =>
      'Your feedback helps us continuously improve Tallee!';

  @override
  String get file_couldnt_be_accessed => 'The file could not be accessed';

  @override
  String get file_share_instruction =>
      'Manually share the match data in a file for full local transfer.';

  @override
  String get filter => 'Filter';

  @override
  String get finished_matches => 'Finished Matches';

  @override
  String get format_exception => 'Format Exception';

  @override
  String get game => 'Game';

  @override
  String get game_associated => 'Game successfully associated';

  @override
  String get game_deleted => 'Game deleted';

  @override
  String get game_filter_description =>
      'All statistics will be displayed that relate to one of the selected game templates.';

  @override
  String get game_name => 'Game Name';

  @override
  String get games => 'Games';

  @override
  String get general => 'General';

  @override
  String get get_started => 'Get started';

  @override
  String get group => 'Group';

  @override
  String get group_associated => 'Group successfully associated';

  @override
  String get group_deleted => 'Group deleted';

  @override
  String get group_filter_description =>
      'All statistics will be displayed that relate to one of the selected groups.';

  @override
  String get group_members => 'Group Members';

  @override
  String get group_name => 'Group name';

  @override
  String get groups => 'Groups';

  @override
  String here_is_shared_match(String matchName) {
    return 'Here is the shared match \"$matchName\"';
  }

  @override
  String get highest_score => 'Highest Score';

  @override
  String get highest_score_description => 'The highest score wins.';

  @override
  String get import_canceled => 'Import canceled';

  @override
  String get import_data => 'Import data';

  @override
  String get import_description =>
      'Import your Tallee data (.json) from a previously exported file. This is meant for restoring a backup or transferring data between devices. To import shared matches, tap the QR code icon in the match view.';

  @override
  String get import_file_instruction =>
      'Select a match file (.tallee) exported from Tallee match share to import the data.';

  @override
  String get import_match => 'Import match';

  @override
  String get import_preview_description =>
      'The following data will be imported';

  @override
  String get incompatible_version =>
      'This file was created with a different version of Tallee and can\'t be imported. Please update your app and try again.';

  @override
  String get info => 'Info';

  @override
  String get input_token_instruction =>
      'Input a match share token another person created using Tallee to import the match.';

  @override
  String get invalid_email => 'Please enter a valid email address.';

  @override
  String get invalid_extension => 'Invalid file extension.';

  @override
  String get invalid_file => 'Invalid File.';

  @override
  String get invalid_qr_code => 'This QR code is invalid or expired.';

  @override
  String get invalid_schema => 'Invalid Schema';

  @override
  String get invalid_token => 'Invalid token';

  @override
  String get last_180_days => 'Last 180 days';

  @override
  String get last_30_days => 'Last 30 days';

  @override
  String get last_7_days => 'Last 7 days';

  @override
  String get last_90_days => 'Last 90 days';

  @override
  String get last_played => 'Last played';

  @override
  String get last_year => 'Last year';

  @override
  String get later => 'Later';

  @override
  String get legal => 'Legal';

  @override
  String get legal_notice => 'Legal Notice';

  @override
  String get licenses => 'Licenses';

  @override
  String lives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lives',
      one: 'Life',
    );
    return '$_temp0';
  }

  @override
  String get lives_description =>
      'Whoever has at least one life left at the end wins.';

  @override
  String get loading => 'Loading...';

  @override
  String get loading_match => 'Loading match...';

  @override
  String get longest_time => 'Longest Time';

  @override
  String get longest_time_description => 'The longest time wins.';

  @override
  String get longest_time_statistic => 'Longest time';

  @override
  String get loser => 'Loser';

  @override
  String get loser_description => 'Choose a loser.';

  @override
  String get lowest_score => 'Lowest Score';

  @override
  String get lowest_score_description => 'The lowest score wins.';

  @override
  String get manage_members => 'Manage Members';

  @override
  String get match => 'Match';

  @override
  String get match_deleted => 'Match deleted';

  @override
  String get match_in_progress => 'Match in progress...';

  @override
  String get match_name => 'Match name';

  @override
  String get match_not_ended_share_warning =>
      'Matches can only be shared once they have ended.';

  @override
  String get match_receive => 'Match Receive';

  @override
  String get match_share => 'Match Share';

  @override
  String get matches => 'Matches';

  @override
  String get matches_played => 'Matches played';

  @override
  String get matches_won => 'Matches won';

  @override
  String get member => 'Member';

  @override
  String get members => 'Members';

  @override
  String get name => 'Name';

  @override
  String get names_or_descriptions_too_long =>
      'The data contains names or descriptions that are too long.';

  @override
  String get network_error => 'Network error. Please check your connection.';

  @override
  String get new_game_will_be_created => 'New game will be created';

  @override
  String get new_group_will_be_created => 'New group will be created';

  @override
  String new_players_will_be_created(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new players will be created',
      one: '1 new player will be created',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Next';

  @override
  String get no => 'No';

  @override
  String get no_data_to_export => 'No data to export';

  @override
  String get no_games => 'No Games';

  @override
  String get no_games_created_yet => 'No games created yet';

  @override
  String get no_groups => 'No Groups';

  @override
  String get no_groups_created_yet => 'No groups created yet';

  @override
  String get no_license_text_available => 'No license text available';

  @override
  String get no_matches => 'No Matches';

  @override
  String get no_matches_created_yet => 'No matches created yet';

  @override
  String get no_matches_played_yet => 'No games played yet';

  @override
  String get no_matching_local_game_found =>
      'No matching local game found.\nA new game will be created.';

  @override
  String get no_matching_local_group_found =>
      'No matching local group found.\nA new group will be created.';

  @override
  String get no_players => 'No Players';

  @override
  String get no_players_available => 'No players available';

  @override
  String get no_players_created_yet => 'No players created yet';

  @override
  String get no_players_found_with_that_name =>
      'No players found with that name';

  @override
  String get no_players_selected => 'No players selected';

  @override
  String get no_results => 'No Results';

  @override
  String get no_results_entered_yet => 'No results entered yet';

  @override
  String get no_statistics => 'No Statistics';

  @override
  String get no_statistics_created_yet => 'No statistics created yet';

  @override
  String get no_statistics_with_filter =>
      'No statistics with the selected filter';

  @override
  String get no_suitable_matches_yet => 'No suitable matches yet';

  @override
  String get no_teams_available => 'No teams available';

  @override
  String get no_type_selected_yet => 'No type selected yet';

  @override
  String get none => 'None';

  @override
  String get none_group => 'None';

  @override
  String get not_part_of_any_group => 'Not part of any group yet';

  @override
  String get onboarding_groups_teams_desc =>
      'Organize your gaming circle into groups and split players into teams for any match.';

  @override
  String get onboarding_groups_teams_title => 'Groups & Teams';

  @override
  String get onboarding_privacy_desc =>
      'Share matches easily via QR-codes or export specific matches and full backups as local files.';

  @override
  String get onboarding_privacy_title => 'Sharing & Backup';

  @override
  String get onboarding_rulesets_desc =>
      'Create custom games and pick the ruleset that fits: highest score, lives, placement and more.';

  @override
  String get onboarding_rulesets_title => 'Flexible Rulesets';

  @override
  String get onboarding_statistics_desc =>
      'Get insights into your games with custom statistics scoped to your needs.';

  @override
  String get onboarding_statistics_title => 'Game Statistics';

  @override
  String get onboarding_welcome_desc =>
      'Your companion for game nights. Record matches, track winners and manage your play history.';

  @override
  String get onboarding_welcome_title => 'Welcome to Tallee';

  @override
  String get online_sharing_consent_text =>
      'To allow others to load your match, the game data needs to be transferred to our server. The share token is only temporarily valid, and the data will be deleted automatically after 10 minutes. Would you like to enable online sharing?';

  @override
  String get online_sharing_disabled => 'Online sharing is disabled';

  @override
  String get online_sharing_info_text =>
      'To share matches via qr code or token, the app connects to external servers. To protect your privacy, this feature is disabled by default. All transmitted data is automatically deleted after 10 minutes. You can also share games locally as files.';

  @override
  String get online_sharing_title => 'Activate Online Sharing';

  @override
  String get open_settings => 'Open Settings';

  @override
  String get optional => 'optional';

  @override
  String pair(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pairs',
      one: 'Pair',
    );
    return '$_temp0';
  }

  @override
  String get parsing_error => 'Data parsing error. Please try again later.';

  @override
  String get place => 'place';

  @override
  String get placement => 'Placement';

  @override
  String get placement_description => 'Rank all players from first to last.';

  @override
  String get played_matches => 'Played Matches';

  @override
  String player_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Players',
      one: '1 Player',
    );
    return '$_temp0';
  }

  @override
  String get player_name => 'Player name';

  @override
  String get player_profile => 'Player Profile';

  @override
  String get players => 'Players';

  @override
  String get point => 'Point';

  @override
  String get points => 'Points';

  @override
  String get preview => 'Preview';

  @override
  String get preview_match => 'Preview match';

  @override
  String get privacy_policy => 'Privacy Policy';

  @override
  String get qr_code_expired => 'QR Code expired';

  @override
  String get qr_code_parsing_error =>
      'The scanned code does not contain valid match data.';

  @override
  String get random_color => 'Random color';

  @override
  String get remove_from_favourites => 'Remove from favourites';

  @override
  String get report_error => 'Report Error';

  @override
  String get required => 'required';

  @override
  String get reset_filter => 'Reset Filter';

  @override
  String get results => 'Results';

  @override
  String get ruleset => 'Ruleset';

  @override
  String get save_changes => 'Save Changes';

  @override
  String get save_file => 'Save File';

  @override
  String get save_match => 'Save match';

  @override
  String get scan_qr_code_instruction =>
      'Scan the qr code with another Tallee app to share the match.';

  @override
  String get scan_qr_receive_instruction =>
      'Scan the QR code of another Tallee app to receive the match.';

  @override
  String get scope => 'Scope';

  @override
  String get search_for_games => 'Search for games';

  @override
  String get search_for_groups => 'Search for groups';

  @override
  String get search_for_players => 'Search for players';

  @override
  String get search_for_scopes => 'Search for scopes';

  @override
  String get search_for_timeframes => 'Search for timeframes';

  @override
  String get search_for_types => 'Search for types';

  @override
  String get select_a_color_description =>
      'Select the display color for your statistic.';

  @override
  String get select_a_group_color_description =>
      'Select the display color for your group.';

  @override
  String get select_a_scope => 'Select a scope';

  @override
  String get select_a_scope_description =>
      'Select the groups or game templates to limit your statistic to.';

  @override
  String get select_a_theme_description => 'Select the app\'s displayed theme.';

  @override
  String get select_a_timeframe_description =>
      'Select the time period for your statistic.';

  @override
  String get select_a_type => 'Select a type';

  @override
  String get select_a_type_description => 'Select a type for your statistic.';

  @override
  String get select_games => 'Select games';

  @override
  String get select_groups => 'Select groups';

  @override
  String get select_loser => 'Select Loser';

  @override
  String get select_winners => 'Select Winners';

  @override
  String get selected_games => 'Selected games';

  @override
  String get selected_groups => 'Selected groups';

  @override
  String get selected_players => 'Selected players';

  @override
  String get send_code_instruction =>
      'Send this code to a person who also has Tallee to share the current match.';

  @override
  String get send_feedback => 'Send Feedback';

  @override
  String get sending => 'Sending...';

  @override
  String get server_error => 'Internal server error';

  @override
  String get settings => 'Settings';

  @override
  String get share => 'Share';

  @override
  String get share_as_qr_code_info =>
      'To share a match as a QR code with others, online sharing must be enabled';

  @override
  String get share_as_token_info =>
      'To share a match as a token with others, online sharing must be enabled';

  @override
  String share_match_text(String code) {
    return 'Here is the match data for our game! Enter code $code in Tallee.';
  }

  @override
  String get share_match_title => 'Match Share';

  @override
  String get share_token_format_info =>
      'Share tokens consist of 6 alphanumeric characters.';

  @override
  String get shortest_time => 'Shortest Time';

  @override
  String get shortest_time_description => 'The shortest time wins.';

  @override
  String get shortest_time_statistic => 'Shortest time';

  @override
  String get showcase_create_game_button =>
      'Tap \"Create Game\" once you\'re ready.';

  @override
  String get showcase_create_game_name => 'Set a name for the game here.';

  @override
  String get showcase_create_game_ruleset =>
      'By default, the \"Winner\" ruleset is selected, which we\'ll use for this example. For other rulesets, tap the tile.';

  @override
  String get showcase_create_match_button =>
      'Once you\'ve configured all the settings, tap here to create the match.';

  @override
  String get showcase_create_match_game =>
      'Select the game you created earlier by tapping here.';

  @override
  String get showcase_create_match_name => 'Give your match a name.';

  @override
  String get showcase_create_match_players =>
      'Select the participating players here. To create new ones, tap the plus icon next to the search bar after entering a name.';

  @override
  String get showcase_game_view_create =>
      'Tap the button below to create a new game template.';

  @override
  String get showcase_match_view_create =>
      'Let\'s track your first match. Tap the \"Create Match\" button to get started.';

  @override
  String get showcase_nav_game =>
      'To create a match, you first need to create a game. Let\'s start by switching to the Games tab.';

  @override
  String get showcase_nav_match =>
      'Now that we\'ve created a game, we can switch to the Matches tab.';

  @override
  String get showcase_select_winner =>
      'To set your winners, simply select them here and tap the Save button below.';

  @override
  String get skip => 'Skip';

  @override
  String get sort => 'Sort';

  @override
  String get start_all => 'Start all';

  @override
  String get start_onboarding => 'Start Onboarding';

  @override
  String get start_timer => 'Start timer';

  @override
  String get statistic => 'Statistic';

  @override
  String get statistics => 'Statistics';

  @override
  String get stop_all => 'Stop all';

  @override
  String get stop_timer => 'Stop timer';

  @override
  String successfully_added_player(String playerName) {
    return 'Successfully added player $playerName';
  }

  @override
  String get successfully_processed_file => 'Successfully processed file';

  @override
  String get tap_another_player_to_create_a_pair =>
      'Tap another player to create a pair';

  @override
  String get tap_import_to_continue => 'Tap import match to continue';

  @override
  String get tap_to_browse => 'Tap to browse';

  @override
  String get tap_to_choose_different_game =>
      'Tap the game to choose a different one';

  @override
  String get tap_to_choose_different_group =>
      'Tap the group to choose a different one';

  @override
  String get tap_to_choose_existing => 'Tap to choose existing';

  @override
  String get team => 'Team';

  @override
  String get team_match => 'Team Match';

  @override
  String get team_matches => 'Team Matches';

  @override
  String get teams => 'Teams';

  @override
  String get thank_you_for_feedback => 'Thank you for your feedback!';

  @override
  String get thank_you_for_report => 'Thank you for your error report!';

  @override
  String get theme => 'Theme';

  @override
  String get theme_dark => 'Dark';

  @override
  String get theme_light => 'Light';

  @override
  String get theme_system => 'System';

  @override
  String get there_are_no_games_matching_your_search =>
      'There are no games matching your search';

  @override
  String get there_is_no_game_matching_your_search =>
      'There is no game matching your search';

  @override
  String get there_is_no_group_matching_your_search =>
      'There is no group matching your search';

  @override
  String get there_is_no_match_matching_your_filter =>
      'There is no match matching your filter';

  @override
  String get there_is_no_match_matching_your_search =>
      'There is no match matching your search';

  @override
  String get this_cannot_be_undone => 'This can\'t be undone.';

  @override
  String get tie => 'Tie';

  @override
  String get timeframe => 'Timeframe';

  @override
  String get timeframe_filter_description =>
      'All statistics related to any of the selected time periods are displayed.';

  @override
  String get today => 'Today';

  @override
  String get today_at => 'Today at';

  @override
  String get token_expired => 'Token expired';

  @override
  String top_n(int count) {
    return 'Top $count';
  }

  @override
  String get total_losses => 'Total losses';

  @override
  String get total_matches => 'Total matches';

  @override
  String get total_score => 'Total score';

  @override
  String get total_time => 'Total time';

  @override
  String get total_wins => 'Total wins';

  @override
  String get type => 'Type';

  @override
  String get type_filter_description =>
      'All statistics matching any of the selected types are displayed.';

  @override
  String get unexpected_error => 'An unexpected error occurred.';

  @override
  String get unknown_exception => 'Unknown Exception (see console)';

  @override
  String get unsatisfied => 'Unsatisfied?';

  @override
  String get update_app_export_desc =>
      'You don\'t have the newest App-Version, this can lead to problems when trying to import your data into another Tallee app.';

  @override
  String get update_app_import_desc =>
      'You don\'t have the newest App-Version, this can lead to problems when trying to import your data.';

  @override
  String get update_app_version =>
      'Please update your apps to the newest version and try it again.';

  @override
  String get update_available => 'Update Available';

  @override
  String get update_available_content => 'A new version is available.';

  @override
  String get update_features_fixes_desc =>
      'Please update the app to access the latest features and improvements.';

  @override
  String get update_now => 'Update Now';

  @override
  String get version => 'Version';

  @override
  String get version_copied_to_clipboard => 'Version copied to clipboard';

  @override
  String get whats_new => 'What\'s new?';

  @override
  String get winner => 'Winner';

  @override
  String get winner_description => 'Choose one or more winners.';

  @override
  String get winrate => 'Winrate';

  @override
  String get worst_score => 'Worst score';

  @override
  String get write_email => 'Write an email';

  @override
  String get yes => 'Yes';

  @override
  String get yesterday_at => 'Yesterday at';

  @override
  String get your_statistic_will_be_shown_here =>
      'Your statistic will be shown here';
}
