// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get active_matches => 'Active matches';

  @override
  String get add_team => 'Add team';

  @override
  String get add_to_favourites => 'Add to favorites';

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
  String get associate_game => 'Associate game';

  @override
  String get associate_group => 'Associate group';

  @override
  String get associate_players => 'Associate players';

  @override
  String get average_score => 'Average score';

  @override
  String get best_player => 'Best player';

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
  String get choose_game => 'Choose game';

  @override
  String get choose_group => 'Choose group';

  @override
  String get choose_match_file => 'Choose match file';

  @override
  String get choose_other_file => 'Please choose another file.';

  @override
  String get choose_ruleset_description =>
      'Choose the ruleset you want to play with.';

  @override
  String get choose_scopes => 'Choose scopes';

  @override
  String get choose_timeframes => 'Choose timeframes';

  @override
  String get choose_types => 'Choose types';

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
      'Tallee is developed openly. Tap here to go to the repository to report bugs, suggest features or contribute code yourself.';

  @override
  String get copy_code => 'Copy code';

  @override
  String could_not_add_player(String playerName) {
    return 'Could not add player $playerName';
  }

  @override
  String get create_as_new => 'Create as new';

  @override
  String get create_game => 'Create game';

  @override
  String get create_group => 'Create group';

  @override
  String get create_match => 'Create match';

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
  String get danger_zone => 'Danger zone';

  @override
  String get data_backup => 'Data & backup';

  @override
  String get data_successfully_deleted => 'Data successfully deleted';

  @override
  String get data_successfully_exported => 'Data successfully exported';

  @override
  String get data_successfully_imported => 'Data successfully imported';

  @override
  String get data_transfer => 'Data transfer';

  @override
  String get data_transfer_description =>
      'Export and import all your matches, players, groups, games and statistics into a file. This serves as a backup or to transfer data to a new device. To share your matches with friends, open a match and select \"Share\".';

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
      'Delete all your local data. This action cannot be undone.';

  @override
  String get delete_game => 'Delete game';

  @override
  String delete_game_with_matches_warning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return 'If you delete this game, $_temp0 using this game will also be deleted.';
  }

  @override
  String get delete_group => 'Delete group';

  @override
  String get delete_group_warning_details =>
      'This action cannot be undone. The group will be removed from all matches, but members will remain assigned to those matches.';

  @override
  String get delete_match => 'Delete match';

  @override
  String get delete_player => 'Delete player';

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
  String get dev_all_preferences_resetted =>
      'All preferences resetted. Restart the app to apply all changes.';

  @override
  String get dev_options => 'Developer options';

  @override
  String get dev_preferences_reset => 'Preferences reset';

  @override
  String get dev_reset_all_preferences => 'Reset all preferences';

  @override
  String get dev_reset_all_preferences_description =>
      'Resets all preferences including theme, onboarding and tour progress.';

  @override
  String get dev_reset_user_preferences => 'Reset user preferences';

  @override
  String get dev_reset_user_preferences_description =>
      'Resets the filters for games and statistics, as well as the consent to share.';

  @override
  String get dev_show_onboarding => 'Show onboarding';

  @override
  String get dev_show_whats_new => 'Show what\'s new';

  @override
  String get do_you_like_the_app => 'Do you like the app?';

  @override
  String get dont_update => 'Don\'t update';

  @override
  String get drag_to_set_placement => 'Drag to set placement';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get edit_game => 'Edit game';

  @override
  String get edit_group => 'Edit group';

  @override
  String get edit_match => 'Edit match';

  @override
  String get edit_player => 'Edit player';

  @override
  String get email => 'Email address';

  @override
  String get enable => 'Enable';

  @override
  String get end_match => 'End match';

  @override
  String get enter_results => 'Enter results';

  @override
  String get error_creating_game =>
      'Error while creating game. Please try again.';

  @override
  String get error_creating_group =>
      'Error while creating group. Please try again.';

  @override
  String get error_creating_match =>
      'Error while creating match. Please try again.';

  @override
  String get error_deleting_data =>
      'Error while deleting data. Please try again.';

  @override
  String get error_deleting_game =>
      'Error while deleting game. Please try again.';

  @override
  String get error_deleting_group =>
      'Error while deleting group. Please try again.';

  @override
  String get error_deleting_match =>
      'Error while deleting match. Please try again.';

  @override
  String get error_editing_game =>
      'Error while editing game. Please try again.';

  @override
  String get error_editing_group =>
      'Error while editing group. Please try again.';

  @override
  String get error_editing_match =>
      'Error while editing match. Please try again.';

  @override
  String get error_editing_player =>
      'Error while editing player. Please try again.';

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
  String get error_saving_results =>
      'Error while saving results. Please try again.';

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
  String get favourites => 'Favorites';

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
  String get finished_matches => 'Finished matches';

  @override
  String get format_exception => 'Format error';

  @override
  String get game => 'Game';

  @override
  String get game_associated => 'Game successfully associated';

  @override
  String get game_deleted => 'Game deleted';

  @override
  String get game_filter_description =>
      'All statistics will be displayed that relate to one of the selected games.';

  @override
  String get game_name => 'Game name';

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
  String get group_members => 'Group members';

  @override
  String get group_name => 'Group name';

  @override
  String get groups => 'Groups';

  @override
  String here_is_shared_match(String matchName) {
    return 'Here is the shared match \"$matchName\"';
  }

  @override
  String get highest_score => 'Highest score';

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
      'Enter a code another person created using Tallee to import the match.';

  @override
  String get invalid_email => 'Please enter a valid email address.';

  @override
  String get invalid_extension => 'Invalid file extension.';

  @override
  String get invalid_file => 'Invalid file.';

  @override
  String get invalid_qr_code => 'This QR code is invalid or expired.';

  @override
  String get invalid_schema => 'Invalid schema';

  @override
  String get invalid_token => 'Invalid code';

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
  String get legal_notice => 'Legal notice';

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
  String get loser => 'Loser';

  @override
  String get loser_description => 'Choose a loser.';

  @override
  String get lowest_score => 'Lowest score';

  @override
  String get lowest_score_description => 'The lowest score wins.';

  @override
  String get manage_members => 'Manage members';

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
  String get match_receive => 'Receive match';

  @override
  String get match_share => 'Share match';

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
  String get no_games => 'No games';

  @override
  String get no_games_created_yet =>
      'You haven\'t created any games yet. Create a new game so it will appear here.';

  @override
  String get no_games_created_yet_plus =>
      'You haven\'t created any games yet. Create a new game with the button in the upper right corner so it will appear here.';

  @override
  String get no_groups => 'No Groups';

  @override
  String get no_groups_created_yet =>
      'You haven\'t created any groups yet. Create a new group so it will appear here.';

  @override
  String get no_groups_created_yet_plus =>
      'You haven\'t created any groups yet. Create a new group with the button in the upper right corner so it will appear here.';

  @override
  String get no_license_text_available => 'No license text available';

  @override
  String get no_matches => 'No matches';

  @override
  String get no_matches_created_yet =>
      'You haven\'t created any matches yet. Create a new match so it will appear here.';

  @override
  String get no_matches_played_yet => 'No matches played yet';

  @override
  String get no_matching_local_game_found =>
      'No matching local game found. A new game will be created.';

  @override
  String get no_matching_local_group_found =>
      'No matching local group found. A new group will be created.';

  @override
  String get no_players => 'No players';

  @override
  String get no_players_available => 'No players available';

  @override
  String get no_players_created_yet => 'You haven\'t created any players yet.';

  @override
  String get no_players_found_with_that_name =>
      'No players found with that name';

  @override
  String get no_players_selected => 'No players selected';

  @override
  String get no_results => 'No results';

  @override
  String get no_results_entered_yet => 'No results entered yet';

  @override
  String get no_statistics => 'No statistics';

  @override
  String get no_statistics_created_yet =>
      'You haven\'t created any statistics yet. Create a new statistic so it will appear here.';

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
  String get ok => 'OK';

  @override
  String get onboarding_groups_teams_desc =>
      'Organize your gaming circle into groups and split players into teams for any match.';

  @override
  String get onboarding_groups_teams_title => 'Groups & teams';

  @override
  String get onboarding_privacy_desc =>
      'Share matches easily via QR codes or export specific matches and full backups as local files.';

  @override
  String get onboarding_privacy_title => 'Sharing & backup';

  @override
  String get onboarding_rulesets_desc =>
      'Create custom games and pick the ruleset that fits: highest score, lives, placement and more.';

  @override
  String get onboarding_rulesets_title => 'Flexible rulesets';

  @override
  String get onboarding_statistics_desc =>
      'Get insights into your matches with custom statistics scoped to your needs.';

  @override
  String get onboarding_statistics_title => 'Game statistics';

  @override
  String get onboarding_welcome_desc =>
      'Your companion for game nights. Record matches, track winners and manage your play history.';

  @override
  String get onboarding_welcome_title => 'Welcome to Tallee';

  @override
  String get online_sharing_consent_text =>
      'To allow others to load your match, the game data needs to be transferred to our server. The code is only temporarily valid, and the data will be deleted automatically after 10 minutes. Would you like to enable online sharing?';

  @override
  String get online_sharing_disabled => 'Online sharing is disabled';

  @override
  String get online_sharing_info_text =>
      'To share matches via a QR code or a code, the app connects to external servers. To protect your privacy, this feature is disabled by default. All transmitted data is automatically deleted after 10 minutes. You can also share matches locally as files.';

  @override
  String get online_sharing_title => 'Enable online sharing';

  @override
  String get open_settings => 'Open settings';

  @override
  String get optional => 'optional';

  @override
  String pair(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pairs',
      one: 'pair',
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
  String get played_matches => 'Played matches';

  @override
  String player_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players',
      one: '1 player',
    );
    return '$_temp0';
  }

  @override
  String get player_name => 'Player name';

  @override
  String get player_profile => 'Player profile';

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
  String get privacy_policy => 'Privacy policy';

  @override
  String get qr_code_expired => 'QR code expired';

  @override
  String get qr_code_parsing_error =>
      'The scanned code does not contain valid match data.';

  @override
  String get random_color => 'Random color';

  @override
  String get remove_from_favourites => 'Remove from favorites';

  @override
  String get report_error => 'Report error';

  @override
  String get required => 'required';

  @override
  String get reset_filter => 'Reset filter';

  @override
  String get results => 'Results';

  @override
  String get ruleset => 'Ruleset';

  @override
  String get save_changes => 'Save changes';

  @override
  String get save_file => 'Save file';

  @override
  String get save_match => 'Save match';

  @override
  String get scan_qr_code_instruction =>
      'Scan the QR code with another Tallee app to share the match.';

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
      'Select the groups or games to limit your statistic to.';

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
  String get select_loser => 'Select loser';

  @override
  String get select_winners => 'Select winners';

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
  String get send_feedback => 'Send feedback';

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
      'To share a match as a code with others, online sharing must be enabled';

  @override
  String share_match_text(String code) {
    return 'Here is the match data for our game! Enter code $code in Tallee.';
  }

  @override
  String get share_match_title => 'Share match';

  @override
  String get share_token_format_info =>
      'Codes consist of 6 alphanumeric characters.';

  @override
  String get showcase_create_game_button =>
      'Tap \"Create game\" once you\'re ready.';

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
      'Tap the button below to create a new game.';

  @override
  String get showcase_match_view_create =>
      'Let\'s track your first match. Tap the \"Create match\" button to get started.';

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
  String get sort_by => 'Sort by';

  @override
  String get start_onboarding => 'Start onboarding';

  @override
  String get statistic => 'Statistic';

  @override
  String get statistics => 'Statistics';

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
  String get tap_import_to_continue => 'Tap \"Import match\" to continue';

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
  String get team_match => 'Team match';

  @override
  String get team_matches => 'Team matches';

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
      'There are no games matching your search.';

  @override
  String get there_is_no_game_matching_your_search =>
      'There is no game matching your search.';

  @override
  String get there_is_no_group_matching_your_search =>
      'There is no group matching your search.';

  @override
  String get there_is_no_match_matching_your_filter =>
      'There is no match matching your filter.';

  @override
  String get there_is_no_match_matching_your_search =>
      'There is no match matching your search.';

  @override
  String get this_cannot_be_undone => 'This action cannot be undone.';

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
  String get token_expired => 'Code expired';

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
  String get total_wins => 'Total wins';

  @override
  String get tour_end_hint_content =>
      'You can restart the tour anytime in the settings.';

  @override
  String get tour_end_hint_title => 'Didn\'t quite follow along?';

  @override
  String get type => 'Type';

  @override
  String get type_filter_description =>
      'All statistics matching any of the selected types are displayed.';

  @override
  String get unexpected_error => 'An unexpected error occurred.';

  @override
  String get unknown_exception => 'Unknown exception';

  @override
  String get unsatisfied => 'Unsatisfied?';

  @override
  String get update_app_export_desc =>
      'You don\'t have the latest app version, which can lead to problems when trying to import your data into another Tallee app.';

  @override
  String get update_app_import_desc =>
      'You don\'t have the latest app version, which can lead to problems when trying to import your data.';

  @override
  String get update_app_version =>
      'Please update your apps to the latest version and try again.';

  @override
  String get update_available => 'Update available';

  @override
  String get update_available_content => 'A new version is available.';

  @override
  String get update_features_fixes_desc =>
      'Please update the app to access the latest features and improvements.';

  @override
  String get update_now => 'Update now';

  @override
  String get version => 'Version';

  @override
  String get version_copied_to_clipboard => 'Version copied to clipboard';

  @override
  String get whats_new => 'What\'s new';

  @override
  String get winner => 'Winner';

  @override
  String get winner_description => 'Choose one or more winners.';

  @override
  String get winrate => 'Win rate';

  @override
  String get worst_score => 'Worst score';

  @override
  String get write_email => 'Write an email';

  @override
  String get yes => 'Yes';

  @override
  String get yesterday_at => 'Yesterday at';
}
