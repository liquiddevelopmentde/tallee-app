import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @active_matches.
  ///
  /// In en, this message translates to:
  /// **'Active matches'**
  String get active_matches;

  /// No description provided for @add_team.
  ///
  /// In en, this message translates to:
  /// **'Add team'**
  String get add_team;

  /// No description provided for @add_to_favourites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get add_to_favourites;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @all_players.
  ///
  /// In en, this message translates to:
  /// **'All players'**
  String get all_players;

  /// No description provided for @all_players_associated.
  ///
  /// In en, this message translates to:
  /// **'All players successfully associated'**
  String get all_players_associated;

  /// No description provided for @all_players_selected.
  ///
  /// In en, this message translates to:
  /// **'All players selected'**
  String get all_players_selected;

  /// No description provided for @all_time.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get all_time;

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'Tallee'**
  String get app_name;

  /// No description provided for @ascending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get ascending;

  /// No description provided for @associate_game.
  ///
  /// In en, this message translates to:
  /// **'Associate game'**
  String get associate_game;

  /// No description provided for @associate_group.
  ///
  /// In en, this message translates to:
  /// **'Associate group'**
  String get associate_group;

  /// No description provided for @associate_players.
  ///
  /// In en, this message translates to:
  /// **'Associate players'**
  String get associate_players;

  /// No description provided for @average_score.
  ///
  /// In en, this message translates to:
  /// **'Average score'**
  String get average_score;

  /// No description provided for @best_player.
  ///
  /// In en, this message translates to:
  /// **'Best player'**
  String get best_player;

  /// No description provided for @best_score.
  ///
  /// In en, this message translates to:
  /// **'Best score'**
  String get best_score;

  /// No description provided for @camera_error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while accessing the camera.'**
  String get camera_error;

  /// No description provided for @camera_permission_denied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is required to scan QR codes. Please allow camera access in your device settings.'**
  String get camera_permission_denied;

  /// No description provided for @camera_unsupported.
  ///
  /// In en, this message translates to:
  /// **'Scanning QR codes is not supported on this device.'**
  String get camera_unsupported;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @choose_color_description.
  ///
  /// In en, this message translates to:
  /// **'Choose the color for your game.'**
  String get choose_color_description;

  /// No description provided for @choose_date_range.
  ///
  /// In en, this message translates to:
  /// **'Choose date range'**
  String get choose_date_range;

  /// No description provided for @choose_game.
  ///
  /// In en, this message translates to:
  /// **'Choose game'**
  String get choose_game;

  /// No description provided for @choose_group.
  ///
  /// In en, this message translates to:
  /// **'Choose group'**
  String get choose_group;

  /// No description provided for @choose_match_file.
  ///
  /// In en, this message translates to:
  /// **'Choose match file'**
  String get choose_match_file;

  /// No description provided for @choose_other_file.
  ///
  /// In en, this message translates to:
  /// **'Please choose another file.'**
  String get choose_other_file;

  /// No description provided for @choose_ruleset_description.
  ///
  /// In en, this message translates to:
  /// **'Choose the ruleset you want to play with.'**
  String get choose_ruleset_description;

  /// No description provided for @choose_scopes.
  ///
  /// In en, this message translates to:
  /// **'Choose scopes'**
  String get choose_scopes;

  /// No description provided for @choose_timeframes.
  ///
  /// In en, this message translates to:
  /// **'Choose timeframes'**
  String get choose_timeframes;

  /// No description provided for @choose_types.
  ///
  /// In en, this message translates to:
  /// **'Choose types'**
  String get choose_types;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @code_copied.
  ///
  /// In en, this message translates to:
  /// **'Code copied to clipboard'**
  String get code_copied;

  /// No description provided for @code_pasted_from_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Code pasted from clipboard'**
  String get code_pasted_from_clipboard;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @color_blue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get color_blue;

  /// No description provided for @color_green.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get color_green;

  /// No description provided for @color_orange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get color_orange;

  /// No description provided for @color_pink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get color_pink;

  /// No description provided for @color_purple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get color_purple;

  /// No description provided for @color_red.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get color_red;

  /// No description provided for @color_teal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get color_teal;

  /// No description provided for @color_yellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get color_yellow;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @contact_us_through_mail.
  ///
  /// In en, this message translates to:
  /// **'Feel free to contact us via email directly so we can solve your problem!'**
  String get contact_us_through_mail;

  /// No description provided for @continue_.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_;

  /// No description provided for @contribute.
  ///
  /// In en, this message translates to:
  /// **'Contribute'**
  String get contribute;

  /// No description provided for @contribute_description.
  ///
  /// In en, this message translates to:
  /// **'Tallee is developed openly. Tap here to go to the repository to report bugs, suggest features or contribute code yourself.'**
  String get contribute_description;

  /// No description provided for @copy_code.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copy_code;

  /// No description provided for @could_not_add_player.
  ///
  /// In en, this message translates to:
  /// **'Could not add player {playerName}'**
  String could_not_add_player(String playerName);

  /// No description provided for @create_as_new.
  ///
  /// In en, this message translates to:
  /// **'Create as new'**
  String get create_as_new;

  /// No description provided for @create_game.
  ///
  /// In en, this message translates to:
  /// **'Create game'**
  String get create_game;

  /// No description provided for @create_group.
  ///
  /// In en, this message translates to:
  /// **'Create group'**
  String get create_group;

  /// No description provided for @create_match.
  ///
  /// In en, this message translates to:
  /// **'Create match'**
  String get create_match;

  /// No description provided for @create_new_group.
  ///
  /// In en, this message translates to:
  /// **'Create new group'**
  String get create_new_group;

  /// No description provided for @create_new_match.
  ///
  /// In en, this message translates to:
  /// **'Create new match'**
  String get create_new_match;

  /// No description provided for @create_statistic.
  ///
  /// In en, this message translates to:
  /// **'Create statistic'**
  String get create_statistic;

  /// No description provided for @create_teams.
  ///
  /// In en, this message translates to:
  /// **'Create teams'**
  String get create_teams;

  /// No description provided for @created_on.
  ///
  /// In en, this message translates to:
  /// **'Created on'**
  String get created_on;

  /// No description provided for @creation_date.
  ///
  /// In en, this message translates to:
  /// **'Creation date'**
  String get creation_date;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @danger_zone.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get danger_zone;

  /// No description provided for @data_backup.
  ///
  /// In en, this message translates to:
  /// **'Data & backup'**
  String get data_backup;

  /// No description provided for @data_successfully_deleted.
  ///
  /// In en, this message translates to:
  /// **'Data successfully deleted'**
  String get data_successfully_deleted;

  /// No description provided for @data_successfully_exported.
  ///
  /// In en, this message translates to:
  /// **'Data successfully exported'**
  String get data_successfully_exported;

  /// No description provided for @data_successfully_imported.
  ///
  /// In en, this message translates to:
  /// **'Data successfully imported'**
  String get data_successfully_imported;

  /// No description provided for @data_transfer.
  ///
  /// In en, this message translates to:
  /// **'Data transfer'**
  String get data_transfer;

  /// No description provided for @data_transfer_description.
  ///
  /// In en, this message translates to:
  /// **'Export and import all your matches, players, groups, games and statistics into a file. This serves as a backup or to transfer data to a new device. To share your matches with friends, open a match and select \"Share\".'**
  String get data_transfer_description;

  /// No description provided for @days_ago.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String days_ago(Object count);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @delete_all_data.
  ///
  /// In en, this message translates to:
  /// **'Delete all data'**
  String get delete_all_data;

  /// No description provided for @delete_app_data_description.
  ///
  /// In en, this message translates to:
  /// **'Delete all your local data. This action cannot be undone.'**
  String get delete_app_data_description;

  /// No description provided for @delete_game.
  ///
  /// In en, this message translates to:
  /// **'Delete game'**
  String get delete_game;

  /// No description provided for @delete_game_with_matches_warning.
  ///
  /// In en, this message translates to:
  /// **'If you delete this game, {count, plural, =1{1 match} other{{count} matches}} using this game will also be deleted.'**
  String delete_game_with_matches_warning(int count);

  /// No description provided for @delete_group.
  ///
  /// In en, this message translates to:
  /// **'Delete group'**
  String get delete_group;

  /// No description provided for @delete_group_warning_details.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. The group will be removed from all matches, but members will remain assigned to those matches.'**
  String get delete_group_warning_details;

  /// No description provided for @delete_match.
  ///
  /// In en, this message translates to:
  /// **'Delete match'**
  String get delete_match;

  /// No description provided for @delete_player.
  ///
  /// In en, this message translates to:
  /// **'Delete player'**
  String get delete_player;

  /// No description provided for @delete_player_warning_details.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. Deleted players will still appear in past matches and be included in statistics.'**
  String get delete_player_warning_details;

  /// No description provided for @delete_player_warning_groups_deleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The group \"{groups}\" will also be deleted, because otherwise only one member would remain.} other{The following groups will also be deleted because otherwise only one member would remain in each: {groups}}}'**
  String delete_player_warning_groups_deleted(int count, String groups);

  /// No description provided for @delete_statistic.
  ///
  /// In en, this message translates to:
  /// **'Delete statistic'**
  String get delete_statistic;

  /// No description provided for @deleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deleted;

  /// No description provided for @descending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get descending;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @dev_all_preferences_resetted.
  ///
  /// In en, this message translates to:
  /// **'All preferences resetted. Restart the app to apply all changes.'**
  String get dev_all_preferences_resetted;

  /// No description provided for @dev_options.
  ///
  /// In en, this message translates to:
  /// **'Developer options'**
  String get dev_options;

  /// No description provided for @dev_preferences_reset.
  ///
  /// In en, this message translates to:
  /// **'Preferences reset'**
  String get dev_preferences_reset;

  /// No description provided for @dev_reset_all_preferences.
  ///
  /// In en, this message translates to:
  /// **'Reset all preferences'**
  String get dev_reset_all_preferences;

  /// No description provided for @dev_reset_all_preferences_description.
  ///
  /// In en, this message translates to:
  /// **'Resets all preferences including theme, onboarding and tour progress.'**
  String get dev_reset_all_preferences_description;

  /// No description provided for @dev_reset_user_preferences.
  ///
  /// In en, this message translates to:
  /// **'Reset user preferences'**
  String get dev_reset_user_preferences;

  /// No description provided for @dev_reset_user_preferences_description.
  ///
  /// In en, this message translates to:
  /// **'Resets the filters for games and statistics, as well as the consent to share.'**
  String get dev_reset_user_preferences_description;

  /// No description provided for @dev_show_onboarding.
  ///
  /// In en, this message translates to:
  /// **'Show onboarding'**
  String get dev_show_onboarding;

  /// No description provided for @dev_show_whats_new.
  ///
  /// In en, this message translates to:
  /// **'Show what\'s new'**
  String get dev_show_whats_new;

  /// No description provided for @do_you_like_the_app.
  ///
  /// In en, this message translates to:
  /// **'Do you like the app?'**
  String get do_you_like_the_app;

  /// No description provided for @dont_update.
  ///
  /// In en, this message translates to:
  /// **'Don\'t update'**
  String get dont_update;

  /// No description provided for @drag_to_set_placement.
  ///
  /// In en, this message translates to:
  /// **'Drag to set placement'**
  String get drag_to_set_placement;

  /// No description provided for @duplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate;

  /// No description provided for @edit_game.
  ///
  /// In en, this message translates to:
  /// **'Edit game'**
  String get edit_game;

  /// No description provided for @edit_group.
  ///
  /// In en, this message translates to:
  /// **'Edit group'**
  String get edit_group;

  /// No description provided for @edit_match.
  ///
  /// In en, this message translates to:
  /// **'Edit match'**
  String get edit_match;

  /// No description provided for @edit_player.
  ///
  /// In en, this message translates to:
  /// **'Edit player'**
  String get edit_player;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get email;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @end_match.
  ///
  /// In en, this message translates to:
  /// **'End match'**
  String get end_match;

  /// No description provided for @enter_results.
  ///
  /// In en, this message translates to:
  /// **'Enter results'**
  String get enter_results;

  /// No description provided for @error_creating_game.
  ///
  /// In en, this message translates to:
  /// **'Error while creating game. Please try again.'**
  String get error_creating_game;

  /// No description provided for @error_creating_group.
  ///
  /// In en, this message translates to:
  /// **'Error while creating group. Please try again.'**
  String get error_creating_group;

  /// No description provided for @error_creating_match.
  ///
  /// In en, this message translates to:
  /// **'Error while creating match. Please try again.'**
  String get error_creating_match;

  /// No description provided for @error_deleting_data.
  ///
  /// In en, this message translates to:
  /// **'Error while deleting data. Please try again.'**
  String get error_deleting_data;

  /// No description provided for @error_deleting_game.
  ///
  /// In en, this message translates to:
  /// **'Error while deleting game. Please try again.'**
  String get error_deleting_game;

  /// No description provided for @error_deleting_group.
  ///
  /// In en, this message translates to:
  /// **'Error while deleting group. Please try again.'**
  String get error_deleting_group;

  /// No description provided for @error_deleting_match.
  ///
  /// In en, this message translates to:
  /// **'Error while deleting match. Please try again.'**
  String get error_deleting_match;

  /// No description provided for @error_editing_game.
  ///
  /// In en, this message translates to:
  /// **'Error while editing game. Please try again.'**
  String get error_editing_game;

  /// No description provided for @error_editing_group.
  ///
  /// In en, this message translates to:
  /// **'Error while editing group. Please try again.'**
  String get error_editing_group;

  /// No description provided for @error_editing_match.
  ///
  /// In en, this message translates to:
  /// **'Error while editing match. Please try again.'**
  String get error_editing_match;

  /// No description provided for @error_editing_player.
  ///
  /// In en, this message translates to:
  /// **'Error while editing player. Please try again.'**
  String get error_editing_player;

  /// No description provided for @error_loading_match.
  ///
  /// In en, this message translates to:
  /// **'Error loading match: {error}'**
  String error_loading_match(String error);

  /// No description provided for @error_reading_file.
  ///
  /// In en, this message translates to:
  /// **'Error reading file'**
  String get error_reading_file;

  /// No description provided for @error_report_hint.
  ///
  /// In en, this message translates to:
  /// **'Please describe the steps leading up to the error and how it appeared'**
  String get error_report_hint;

  /// No description provided for @error_report_info_text.
  ///
  /// In en, this message translates to:
  /// **'Reporting an error helps us identify and fix problems in Tallee!'**
  String get error_report_info_text;

  /// No description provided for @error_saving_results.
  ///
  /// In en, this message translates to:
  /// **'Error while saving results. Please try again.'**
  String get error_saving_results;

  /// No description provided for @error_sending_feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback could not be sent. Please try again.'**
  String get error_sending_feedback;

  /// No description provided for @error_while_processing_file_try_again.
  ///
  /// In en, this message translates to:
  /// **'Error while processing file. Please try again.'**
  String get error_while_processing_file_try_again;

  /// No description provided for @expires_in.
  ///
  /// In en, this message translates to:
  /// **'Expires in {time}'**
  String expires_in(String time);

  /// No description provided for @export_canceled.
  ///
  /// In en, this message translates to:
  /// **'Export canceled'**
  String get export_canceled;

  /// No description provided for @export_data.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get export_data;

  /// No description provided for @favourites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favourites;

  /// No description provided for @feedback_and_contribution.
  ///
  /// In en, this message translates to:
  /// **'Shape Tallee'**
  String get feedback_and_contribution;

  /// No description provided for @feedback_hint.
  ///
  /// In en, this message translates to:
  /// **'Your message or feedback'**
  String get feedback_hint;

  /// No description provided for @feedback_info_text.
  ///
  /// In en, this message translates to:
  /// **'Your feedback helps us continuously improve Tallee!'**
  String get feedback_info_text;

  /// No description provided for @file_couldnt_be_accessed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be accessed'**
  String get file_couldnt_be_accessed;

  /// No description provided for @file_share_instruction.
  ///
  /// In en, this message translates to:
  /// **'Manually share the match data in a file for full local transfer.'**
  String get file_share_instruction;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @finished_matches.
  ///
  /// In en, this message translates to:
  /// **'Finished matches'**
  String get finished_matches;

  /// No description provided for @format_exception.
  ///
  /// In en, this message translates to:
  /// **'Format error'**
  String get format_exception;

  /// No description provided for @game.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get game;

  /// No description provided for @game_associated.
  ///
  /// In en, this message translates to:
  /// **'Game successfully associated'**
  String get game_associated;

  /// No description provided for @game_deleted.
  ///
  /// In en, this message translates to:
  /// **'Game deleted'**
  String get game_deleted;

  /// No description provided for @game_filter_description.
  ///
  /// In en, this message translates to:
  /// **'All statistics will be displayed that relate to one of the selected games.'**
  String get game_filter_description;

  /// No description provided for @game_name.
  ///
  /// In en, this message translates to:
  /// **'Game name'**
  String get game_name;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get get_started;

  /// No description provided for @group.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get group;

  /// No description provided for @group_associated.
  ///
  /// In en, this message translates to:
  /// **'Group successfully associated'**
  String get group_associated;

  /// No description provided for @group_deleted.
  ///
  /// In en, this message translates to:
  /// **'Group deleted'**
  String get group_deleted;

  /// No description provided for @group_filter_description.
  ///
  /// In en, this message translates to:
  /// **'All statistics will be displayed that relate to one of the selected groups.'**
  String get group_filter_description;

  /// No description provided for @group_members.
  ///
  /// In en, this message translates to:
  /// **'Group members'**
  String get group_members;

  /// No description provided for @group_name.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get group_name;

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get groups;

  /// No description provided for @here_is_shared_match.
  ///
  /// In en, this message translates to:
  /// **'Here is the shared match \"{matchName}\"'**
  String here_is_shared_match(String matchName);

  /// No description provided for @highest_score.
  ///
  /// In en, this message translates to:
  /// **'Highest score'**
  String get highest_score;

  /// No description provided for @highest_score_description.
  ///
  /// In en, this message translates to:
  /// **'The highest score wins.'**
  String get highest_score_description;

  /// No description provided for @import_canceled.
  ///
  /// In en, this message translates to:
  /// **'Import canceled'**
  String get import_canceled;

  /// No description provided for @import_data.
  ///
  /// In en, this message translates to:
  /// **'Import data'**
  String get import_data;

  /// No description provided for @import_description.
  ///
  /// In en, this message translates to:
  /// **'Import your Tallee data (.json) from a previously exported file. This is meant for restoring a backup or transferring data between devices. To import shared matches, tap the QR code icon in the match view.'**
  String get import_description;

  /// No description provided for @import_file_instruction.
  ///
  /// In en, this message translates to:
  /// **'Select a match file (.tallee) exported from Tallee match share to import the data.'**
  String get import_file_instruction;

  /// No description provided for @import_match.
  ///
  /// In en, this message translates to:
  /// **'Import match'**
  String get import_match;

  /// No description provided for @import_preview_description.
  ///
  /// In en, this message translates to:
  /// **'The following data will be imported'**
  String get import_preview_description;

  /// No description provided for @incompatible_version.
  ///
  /// In en, this message translates to:
  /// **'This file was created with a different version of Tallee and can\'t be imported. Please update your app and try again.'**
  String get incompatible_version;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @input_token_instruction.
  ///
  /// In en, this message translates to:
  /// **'Enter a code another person created using Tallee to import the match.'**
  String get input_token_instruction;

  /// No description provided for @invalid_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get invalid_email;

  /// No description provided for @invalid_extension.
  ///
  /// In en, this message translates to:
  /// **'Invalid file extension.'**
  String get invalid_extension;

  /// No description provided for @invalid_file.
  ///
  /// In en, this message translates to:
  /// **'Invalid file.'**
  String get invalid_file;

  /// No description provided for @invalid_qr_code.
  ///
  /// In en, this message translates to:
  /// **'This QR code is invalid or expired.'**
  String get invalid_qr_code;

  /// No description provided for @invalid_schema.
  ///
  /// In en, this message translates to:
  /// **'Invalid schema'**
  String get invalid_schema;

  /// No description provided for @invalid_token.
  ///
  /// In en, this message translates to:
  /// **'Invalid code'**
  String get invalid_token;

  /// No description provided for @last_180_days.
  ///
  /// In en, this message translates to:
  /// **'Last 180 days'**
  String get last_180_days;

  /// No description provided for @last_30_days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last_30_days;

  /// No description provided for @last_7_days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last_7_days;

  /// No description provided for @last_90_days.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get last_90_days;

  /// No description provided for @last_played.
  ///
  /// In en, this message translates to:
  /// **'Last played'**
  String get last_played;

  /// No description provided for @last_year.
  ///
  /// In en, this message translates to:
  /// **'Last year'**
  String get last_year;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @legal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get legal;

  /// No description provided for @legal_notice.
  ///
  /// In en, this message translates to:
  /// **'Legal notice'**
  String get legal_notice;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// No description provided for @lives.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Life} other{Lives}}'**
  String lives(int count);

  /// No description provided for @lives_description.
  ///
  /// In en, this message translates to:
  /// **'Whoever has at least one life left at the end wins.'**
  String get lives_description;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @loading_match.
  ///
  /// In en, this message translates to:
  /// **'Loading match...'**
  String get loading_match;

  /// No description provided for @loser.
  ///
  /// In en, this message translates to:
  /// **'Loser'**
  String get loser;

  /// No description provided for @loser_description.
  ///
  /// In en, this message translates to:
  /// **'Choose a loser.'**
  String get loser_description;

  /// No description provided for @lowest_score.
  ///
  /// In en, this message translates to:
  /// **'Lowest score'**
  String get lowest_score;

  /// No description provided for @lowest_score_description.
  ///
  /// In en, this message translates to:
  /// **'The lowest score wins.'**
  String get lowest_score_description;

  /// No description provided for @manage_members.
  ///
  /// In en, this message translates to:
  /// **'Manage members'**
  String get manage_members;

  /// No description provided for @match.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get match;

  /// No description provided for @match_deleted.
  ///
  /// In en, this message translates to:
  /// **'Match deleted'**
  String get match_deleted;

  /// No description provided for @match_in_progress.
  ///
  /// In en, this message translates to:
  /// **'Match in progress...'**
  String get match_in_progress;

  /// No description provided for @match_name.
  ///
  /// In en, this message translates to:
  /// **'Match name'**
  String get match_name;

  /// No description provided for @match_not_ended_share_warning.
  ///
  /// In en, this message translates to:
  /// **'Matches can only be shared once they have ended.'**
  String get match_not_ended_share_warning;

  /// No description provided for @match_receive.
  ///
  /// In en, this message translates to:
  /// **'Receive match'**
  String get match_receive;

  /// No description provided for @match_share.
  ///
  /// In en, this message translates to:
  /// **'Share match'**
  String get match_share;

  /// No description provided for @matches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get matches;

  /// No description provided for @matches_played.
  ///
  /// In en, this message translates to:
  /// **'Matches played'**
  String get matches_played;

  /// No description provided for @matches_won.
  ///
  /// In en, this message translates to:
  /// **'Matches won'**
  String get matches_won;

  /// No description provided for @member.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get member;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @names_or_descriptions_too_long.
  ///
  /// In en, this message translates to:
  /// **'The data contains names or descriptions that are too long.'**
  String get names_or_descriptions_too_long;

  /// No description provided for @network_error.
  ///
  /// In en, this message translates to:
  /// **'Network error. Please check your connection.'**
  String get network_error;

  /// No description provided for @new_game_will_be_created.
  ///
  /// In en, this message translates to:
  /// **'New game will be created'**
  String get new_game_will_be_created;

  /// No description provided for @new_group_will_be_created.
  ///
  /// In en, this message translates to:
  /// **'New group will be created'**
  String get new_group_will_be_created;

  /// No description provided for @new_players_will_be_created.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new player will be created} other{{count} new players will be created}}'**
  String new_players_will_be_created(int count);

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @no_data_to_export.
  ///
  /// In en, this message translates to:
  /// **'No data to export'**
  String get no_data_to_export;

  /// No description provided for @no_games.
  ///
  /// In en, this message translates to:
  /// **'No games'**
  String get no_games;

  /// No description provided for @no_games_created_yet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any games yet. Create a new game so it will appear here.'**
  String get no_games_created_yet;

  /// No description provided for @no_games_created_yet_plus.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any games yet. Create a new game with the button in the upper right corner so it will appear here.'**
  String get no_games_created_yet_plus;

  /// No description provided for @no_groups.
  ///
  /// In en, this message translates to:
  /// **'No Groups'**
  String get no_groups;

  /// No description provided for @no_groups_created_yet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any groups yet. Create a new group so it will appear here.'**
  String get no_groups_created_yet;

  /// No description provided for @no_groups_created_yet_plus.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any groups yet. Create a new group with the button in the upper right corner so it will appear here.'**
  String get no_groups_created_yet_plus;

  /// No description provided for @no_license_text_available.
  ///
  /// In en, this message translates to:
  /// **'No license text available'**
  String get no_license_text_available;

  /// No description provided for @no_matches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get no_matches;

  /// No description provided for @no_matches_created_yet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any matches yet. Create a new match so it will appear here.'**
  String get no_matches_created_yet;

  /// No description provided for @no_matches_played_yet.
  ///
  /// In en, this message translates to:
  /// **'No matches played yet'**
  String get no_matches_played_yet;

  /// No description provided for @no_matching_local_game_found.
  ///
  /// In en, this message translates to:
  /// **'No matching local game found. A new game will be created.'**
  String get no_matching_local_game_found;

  /// No description provided for @no_matching_local_group_found.
  ///
  /// In en, this message translates to:
  /// **'No matching local group found. A new group will be created.'**
  String get no_matching_local_group_found;

  /// No description provided for @no_players.
  ///
  /// In en, this message translates to:
  /// **'No players'**
  String get no_players;

  /// No description provided for @no_players_available.
  ///
  /// In en, this message translates to:
  /// **'No players available'**
  String get no_players_available;

  /// No description provided for @no_players_created_yet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any players yet.'**
  String get no_players_created_yet;

  /// No description provided for @no_players_found_with_that_name.
  ///
  /// In en, this message translates to:
  /// **'No players found with that name'**
  String get no_players_found_with_that_name;

  /// No description provided for @no_players_selected.
  ///
  /// In en, this message translates to:
  /// **'No players selected'**
  String get no_players_selected;

  /// No description provided for @no_results.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get no_results;

  /// No description provided for @no_results_entered_yet.
  ///
  /// In en, this message translates to:
  /// **'No results entered yet'**
  String get no_results_entered_yet;

  /// No description provided for @no_statistics.
  ///
  /// In en, this message translates to:
  /// **'No statistics'**
  String get no_statistics;

  /// No description provided for @no_statistics_created_yet.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t created any statistics yet. Create a new statistic so it will appear here.'**
  String get no_statistics_created_yet;

  /// No description provided for @no_statistics_with_filter.
  ///
  /// In en, this message translates to:
  /// **'No statistics with the selected filter'**
  String get no_statistics_with_filter;

  /// No description provided for @no_suitable_matches_yet.
  ///
  /// In en, this message translates to:
  /// **'No suitable matches yet'**
  String get no_suitable_matches_yet;

  /// No description provided for @no_teams_available.
  ///
  /// In en, this message translates to:
  /// **'No teams available'**
  String get no_teams_available;

  /// No description provided for @no_type_selected_yet.
  ///
  /// In en, this message translates to:
  /// **'No type selected yet'**
  String get no_type_selected_yet;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @none_group.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none_group;

  /// No description provided for @not_part_of_any_group.
  ///
  /// In en, this message translates to:
  /// **'Not part of any group yet'**
  String get not_part_of_any_group;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @onboarding_groups_teams_desc.
  ///
  /// In en, this message translates to:
  /// **'Organize your gaming circle into groups and split players into teams for any match.'**
  String get onboarding_groups_teams_desc;

  /// No description provided for @onboarding_groups_teams_title.
  ///
  /// In en, this message translates to:
  /// **'Groups & teams'**
  String get onboarding_groups_teams_title;

  /// No description provided for @onboarding_privacy_desc.
  ///
  /// In en, this message translates to:
  /// **'Share matches easily via QR codes or export specific matches and full backups as local files.'**
  String get onboarding_privacy_desc;

  /// No description provided for @onboarding_privacy_title.
  ///
  /// In en, this message translates to:
  /// **'Sharing & backup'**
  String get onboarding_privacy_title;

  /// No description provided for @onboarding_rulesets_desc.
  ///
  /// In en, this message translates to:
  /// **'Create custom games and pick the ruleset that fits: highest score, lives, placement and more.'**
  String get onboarding_rulesets_desc;

  /// No description provided for @onboarding_rulesets_title.
  ///
  /// In en, this message translates to:
  /// **'Flexible rulesets'**
  String get onboarding_rulesets_title;

  /// No description provided for @onboarding_statistics_desc.
  ///
  /// In en, this message translates to:
  /// **'Get insights into your matches with custom statistics scoped to your needs.'**
  String get onboarding_statistics_desc;

  /// No description provided for @onboarding_statistics_title.
  ///
  /// In en, this message translates to:
  /// **'Game statistics'**
  String get onboarding_statistics_title;

  /// No description provided for @onboarding_welcome_desc.
  ///
  /// In en, this message translates to:
  /// **'Your companion for game nights. Record matches, track winners and manage your play history.'**
  String get onboarding_welcome_desc;

  /// No description provided for @onboarding_welcome_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Tallee'**
  String get onboarding_welcome_title;

  /// No description provided for @online_sharing_consent_text.
  ///
  /// In en, this message translates to:
  /// **'To allow others to load your match, the game data needs to be transferred to our server. The code is only temporarily valid, and the data will be deleted automatically after 10 minutes. Would you like to enable online sharing?'**
  String get online_sharing_consent_text;

  /// No description provided for @online_sharing_disabled.
  ///
  /// In en, this message translates to:
  /// **'Online sharing is disabled'**
  String get online_sharing_disabled;

  /// No description provided for @online_sharing_info_text.
  ///
  /// In en, this message translates to:
  /// **'To share matches via a QR code or a code, the app connects to external servers. To protect your privacy, this feature is disabled by default. All transmitted data is automatically deleted after 10 minutes. You can also share matches locally as files.'**
  String get online_sharing_info_text;

  /// No description provided for @online_sharing_title.
  ///
  /// In en, this message translates to:
  /// **'Enable online sharing'**
  String get online_sharing_title;

  /// No description provided for @open_settings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get open_settings;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get optional;

  /// No description provided for @pair.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{pair} other{pairs}}'**
  String pair(int count);

  /// No description provided for @parsing_error.
  ///
  /// In en, this message translates to:
  /// **'Data parsing error. Please try again later.'**
  String get parsing_error;

  /// No description provided for @place.
  ///
  /// In en, this message translates to:
  /// **'place'**
  String get place;

  /// No description provided for @placement.
  ///
  /// In en, this message translates to:
  /// **'Placement'**
  String get placement;

  /// No description provided for @placement_description.
  ///
  /// In en, this message translates to:
  /// **'Rank all players from first to last.'**
  String get placement_description;

  /// No description provided for @played_matches.
  ///
  /// In en, this message translates to:
  /// **'Played matches'**
  String get played_matches;

  /// No description provided for @player_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 player} other{{count} players}}'**
  String player_count(int count);

  /// No description provided for @player_name.
  ///
  /// In en, this message translates to:
  /// **'Player name'**
  String get player_name;

  /// No description provided for @player_profile.
  ///
  /// In en, this message translates to:
  /// **'Player profile'**
  String get player_profile;

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get players;

  /// No description provided for @point.
  ///
  /// In en, this message translates to:
  /// **'Point'**
  String get point;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @preview_match.
  ///
  /// In en, this message translates to:
  /// **'Preview match'**
  String get preview_match;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacy_policy;

  /// No description provided for @qr_code_expired.
  ///
  /// In en, this message translates to:
  /// **'QR code expired'**
  String get qr_code_expired;

  /// No description provided for @qr_code_parsing_error.
  ///
  /// In en, this message translates to:
  /// **'The scanned code does not contain valid match data.'**
  String get qr_code_parsing_error;

  /// No description provided for @random_color.
  ///
  /// In en, this message translates to:
  /// **'Random color'**
  String get random_color;

  /// No description provided for @remove_from_favourites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get remove_from_favourites;

  /// No description provided for @report_error.
  ///
  /// In en, this message translates to:
  /// **'Report error'**
  String get report_error;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'required'**
  String get required;

  /// No description provided for @reset_filter.
  ///
  /// In en, this message translates to:
  /// **'Reset filter'**
  String get reset_filter;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get results;

  /// No description provided for @ruleset.
  ///
  /// In en, this message translates to:
  /// **'Ruleset'**
  String get ruleset;

  /// No description provided for @save_changes.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get save_changes;

  /// No description provided for @save_file.
  ///
  /// In en, this message translates to:
  /// **'Save file'**
  String get save_file;

  /// No description provided for @save_match.
  ///
  /// In en, this message translates to:
  /// **'Save match'**
  String get save_match;

  /// No description provided for @scan_qr_code_instruction.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code with another Tallee app to share the match.'**
  String get scan_qr_code_instruction;

  /// No description provided for @scan_qr_receive_instruction.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code of another Tallee app to receive the match.'**
  String get scan_qr_receive_instruction;

  /// No description provided for @scope.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get scope;

  /// No description provided for @search_for_games.
  ///
  /// In en, this message translates to:
  /// **'Search for games'**
  String get search_for_games;

  /// No description provided for @search_for_groups.
  ///
  /// In en, this message translates to:
  /// **'Search for groups'**
  String get search_for_groups;

  /// No description provided for @search_for_players.
  ///
  /// In en, this message translates to:
  /// **'Search for players'**
  String get search_for_players;

  /// No description provided for @search_for_scopes.
  ///
  /// In en, this message translates to:
  /// **'Search for scopes'**
  String get search_for_scopes;

  /// No description provided for @search_for_timeframes.
  ///
  /// In en, this message translates to:
  /// **'Search for timeframes'**
  String get search_for_timeframes;

  /// No description provided for @search_for_types.
  ///
  /// In en, this message translates to:
  /// **'Search for types'**
  String get search_for_types;

  /// No description provided for @select_a_color_description.
  ///
  /// In en, this message translates to:
  /// **'Select the display color for your statistic.'**
  String get select_a_color_description;

  /// No description provided for @select_a_group_color_description.
  ///
  /// In en, this message translates to:
  /// **'Select the display color for your group.'**
  String get select_a_group_color_description;

  /// No description provided for @select_a_scope.
  ///
  /// In en, this message translates to:
  /// **'Select a scope'**
  String get select_a_scope;

  /// No description provided for @select_a_scope_description.
  ///
  /// In en, this message translates to:
  /// **'Select the groups or games to limit your statistic to.'**
  String get select_a_scope_description;

  /// No description provided for @select_a_theme_description.
  ///
  /// In en, this message translates to:
  /// **'Select the app\'s displayed theme.'**
  String get select_a_theme_description;

  /// No description provided for @select_a_timeframe_description.
  ///
  /// In en, this message translates to:
  /// **'Select the time period for your statistic.'**
  String get select_a_timeframe_description;

  /// No description provided for @select_a_type.
  ///
  /// In en, this message translates to:
  /// **'Select a type'**
  String get select_a_type;

  /// No description provided for @select_a_type_description.
  ///
  /// In en, this message translates to:
  /// **'Select a type for your statistic.'**
  String get select_a_type_description;

  /// No description provided for @select_games.
  ///
  /// In en, this message translates to:
  /// **'Select games'**
  String get select_games;

  /// No description provided for @select_groups.
  ///
  /// In en, this message translates to:
  /// **'Select groups'**
  String get select_groups;

  /// No description provided for @select_loser.
  ///
  /// In en, this message translates to:
  /// **'Select loser'**
  String get select_loser;

  /// No description provided for @select_winners.
  ///
  /// In en, this message translates to:
  /// **'Select winners'**
  String get select_winners;

  /// No description provided for @selected_games.
  ///
  /// In en, this message translates to:
  /// **'Selected games'**
  String get selected_games;

  /// No description provided for @selected_groups.
  ///
  /// In en, this message translates to:
  /// **'Selected groups'**
  String get selected_groups;

  /// No description provided for @selected_players.
  ///
  /// In en, this message translates to:
  /// **'Selected players'**
  String get selected_players;

  /// No description provided for @send_code_instruction.
  ///
  /// In en, this message translates to:
  /// **'Send this code to a person who also has Tallee to share the current match.'**
  String get send_code_instruction;

  /// No description provided for @send_feedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get send_feedback;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @server_error.
  ///
  /// In en, this message translates to:
  /// **'Internal server error'**
  String get server_error;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @share_as_qr_code_info.
  ///
  /// In en, this message translates to:
  /// **'To share a match as a QR code with others, online sharing must be enabled'**
  String get share_as_qr_code_info;

  /// No description provided for @share_as_token_info.
  ///
  /// In en, this message translates to:
  /// **'To share a match as a code with others, online sharing must be enabled'**
  String get share_as_token_info;

  /// No description provided for @share_match_text.
  ///
  /// In en, this message translates to:
  /// **'Here is the match data for our game! Enter code {code} in Tallee.'**
  String share_match_text(String code);

  /// No description provided for @share_match_title.
  ///
  /// In en, this message translates to:
  /// **'Share match'**
  String get share_match_title;

  /// No description provided for @share_token_format_info.
  ///
  /// In en, this message translates to:
  /// **'Codes consist of 6 alphanumeric characters.'**
  String get share_token_format_info;

  /// No description provided for @showcase_create_game_button.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Create game\" once you\'re ready.'**
  String get showcase_create_game_button;

  /// No description provided for @showcase_create_game_name.
  ///
  /// In en, this message translates to:
  /// **'Set a name for the game here.'**
  String get showcase_create_game_name;

  /// No description provided for @showcase_create_game_ruleset.
  ///
  /// In en, this message translates to:
  /// **'By default, the \"Winner\" ruleset is selected, which we\'ll use for this example. For other rulesets, tap the tile.'**
  String get showcase_create_game_ruleset;

  /// No description provided for @showcase_create_match_button.
  ///
  /// In en, this message translates to:
  /// **'Once you\'ve configured all the settings, tap here to create the match.'**
  String get showcase_create_match_button;

  /// No description provided for @showcase_create_match_game.
  ///
  /// In en, this message translates to:
  /// **'Select the game you created earlier by tapping here.'**
  String get showcase_create_match_game;

  /// No description provided for @showcase_create_match_name.
  ///
  /// In en, this message translates to:
  /// **'Give your match a name.'**
  String get showcase_create_match_name;

  /// No description provided for @showcase_create_match_players.
  ///
  /// In en, this message translates to:
  /// **'Select the participating players here. To create new ones, tap the plus icon next to the search bar after entering a name.'**
  String get showcase_create_match_players;

  /// No description provided for @showcase_game_view_create.
  ///
  /// In en, this message translates to:
  /// **'Tap the button below to create a new game.'**
  String get showcase_game_view_create;

  /// No description provided for @showcase_match_view_create.
  ///
  /// In en, this message translates to:
  /// **'Let\'s track your first match. Tap the \"Create match\" button to get started.'**
  String get showcase_match_view_create;

  /// No description provided for @showcase_nav_game.
  ///
  /// In en, this message translates to:
  /// **'To create a match, you first need to create a game. Let\'s start by switching to the Games tab.'**
  String get showcase_nav_game;

  /// No description provided for @showcase_nav_match.
  ///
  /// In en, this message translates to:
  /// **'Now that we\'ve created a game, we can switch to the Matches tab.'**
  String get showcase_nav_match;

  /// No description provided for @showcase_select_winner.
  ///
  /// In en, this message translates to:
  /// **'To set your winners, simply select them here and tap the Save button below.'**
  String get showcase_select_winner;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @sort_by.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sort_by;

  /// No description provided for @start_onboarding.
  ///
  /// In en, this message translates to:
  /// **'Start onboarding'**
  String get start_onboarding;

  /// No description provided for @statistic.
  ///
  /// In en, this message translates to:
  /// **'Statistic'**
  String get statistic;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// Success message when adding a player
  ///
  /// In en, this message translates to:
  /// **'Successfully added player {playerName}'**
  String successfully_added_player(String playerName);

  /// No description provided for @successfully_processed_file.
  ///
  /// In en, this message translates to:
  /// **'Successfully processed file'**
  String get successfully_processed_file;

  /// No description provided for @tap_another_player_to_create_a_pair.
  ///
  /// In en, this message translates to:
  /// **'Tap another player to create a pair'**
  String get tap_another_player_to_create_a_pair;

  /// No description provided for @tap_import_to_continue.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Import match\" to continue'**
  String get tap_import_to_continue;

  /// No description provided for @tap_to_browse.
  ///
  /// In en, this message translates to:
  /// **'Tap to browse'**
  String get tap_to_browse;

  /// No description provided for @tap_to_choose_different_game.
  ///
  /// In en, this message translates to:
  /// **'Tap the game to choose a different one'**
  String get tap_to_choose_different_game;

  /// No description provided for @tap_to_choose_different_group.
  ///
  /// In en, this message translates to:
  /// **'Tap the group to choose a different one'**
  String get tap_to_choose_different_group;

  /// No description provided for @tap_to_choose_existing.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose existing'**
  String get tap_to_choose_existing;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @team_match.
  ///
  /// In en, this message translates to:
  /// **'Team match'**
  String get team_match;

  /// No description provided for @team_matches.
  ///
  /// In en, this message translates to:
  /// **'Team matches'**
  String get team_matches;

  /// No description provided for @teams.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get teams;

  /// No description provided for @thank_you_for_feedback.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your feedback!'**
  String get thank_you_for_feedback;

  /// No description provided for @thank_you_for_report.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your error report!'**
  String get thank_you_for_report;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @theme_dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get theme_dark;

  /// No description provided for @theme_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get theme_light;

  /// No description provided for @theme_system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get theme_system;

  /// No description provided for @there_are_no_games_matching_your_search.
  ///
  /// In en, this message translates to:
  /// **'There are no games matching your search.'**
  String get there_are_no_games_matching_your_search;

  /// No description provided for @there_is_no_game_matching_your_search.
  ///
  /// In en, this message translates to:
  /// **'There is no game matching your search.'**
  String get there_is_no_game_matching_your_search;

  /// No description provided for @there_is_no_group_matching_your_search.
  ///
  /// In en, this message translates to:
  /// **'There is no group matching your search.'**
  String get there_is_no_group_matching_your_search;

  /// No description provided for @there_is_no_match_matching_your_filter.
  ///
  /// In en, this message translates to:
  /// **'There is no match matching your filter.'**
  String get there_is_no_match_matching_your_filter;

  /// No description provided for @there_is_no_match_matching_your_search.
  ///
  /// In en, this message translates to:
  /// **'There is no match matching your search.'**
  String get there_is_no_match_matching_your_search;

  /// No description provided for @this_cannot_be_undone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get this_cannot_be_undone;

  /// No description provided for @tie.
  ///
  /// In en, this message translates to:
  /// **'Tie'**
  String get tie;

  /// No description provided for @timeframe.
  ///
  /// In en, this message translates to:
  /// **'Timeframe'**
  String get timeframe;

  /// No description provided for @timeframe_filter_description.
  ///
  /// In en, this message translates to:
  /// **'All statistics related to any of the selected time periods are displayed.'**
  String get timeframe_filter_description;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @today_at.
  ///
  /// In en, this message translates to:
  /// **'Today at'**
  String get today_at;

  /// No description provided for @token_expired.
  ///
  /// In en, this message translates to:
  /// **'Code expired'**
  String get token_expired;

  /// No description provided for @top_n.
  ///
  /// In en, this message translates to:
  /// **'Top {count}'**
  String top_n(int count);

  /// No description provided for @total_losses.
  ///
  /// In en, this message translates to:
  /// **'Total losses'**
  String get total_losses;

  /// No description provided for @total_matches.
  ///
  /// In en, this message translates to:
  /// **'Total matches'**
  String get total_matches;

  /// No description provided for @total_score.
  ///
  /// In en, this message translates to:
  /// **'Total score'**
  String get total_score;

  /// No description provided for @total_wins.
  ///
  /// In en, this message translates to:
  /// **'Total wins'**
  String get total_wins;

  /// No description provided for @tour_end_hint_content.
  ///
  /// In en, this message translates to:
  /// **'You can restart the tour anytime in the settings.'**
  String get tour_end_hint_content;

  /// No description provided for @tour_end_hint_title.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t quite follow along?'**
  String get tour_end_hint_title;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @type_filter_description.
  ///
  /// In en, this message translates to:
  /// **'All statistics matching any of the selected types are displayed.'**
  String get type_filter_description;

  /// No description provided for @unexpected_error.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred.'**
  String get unexpected_error;

  /// No description provided for @unknown_exception.
  ///
  /// In en, this message translates to:
  /// **'Unknown exception'**
  String get unknown_exception;

  /// No description provided for @unsatisfied.
  ///
  /// In en, this message translates to:
  /// **'Unsatisfied?'**
  String get unsatisfied;

  /// No description provided for @update_app_export_desc.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have the latest app version, which can lead to problems when trying to import your data into another Tallee app.'**
  String get update_app_export_desc;

  /// No description provided for @update_app_import_desc.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have the latest app version, which can lead to problems when trying to import your data.'**
  String get update_app_import_desc;

  /// No description provided for @update_app_version.
  ///
  /// In en, this message translates to:
  /// **'Please update your apps to the latest version and try again.'**
  String get update_app_version;

  /// No description provided for @update_available.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get update_available;

  /// No description provided for @update_available_content.
  ///
  /// In en, this message translates to:
  /// **'A new version is available.'**
  String get update_available_content;

  /// No description provided for @update_features_fixes_desc.
  ///
  /// In en, this message translates to:
  /// **'Please update the app to access the latest features and improvements.'**
  String get update_features_fixes_desc;

  /// No description provided for @update_now.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get update_now;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @version_copied_to_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Version copied to clipboard'**
  String get version_copied_to_clipboard;

  /// No description provided for @whats_new.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whats_new;

  /// No description provided for @winner.
  ///
  /// In en, this message translates to:
  /// **'Winner'**
  String get winner;

  /// No description provided for @winner_description.
  ///
  /// In en, this message translates to:
  /// **'Choose one or more winners.'**
  String get winner_description;

  /// No description provided for @winrate.
  ///
  /// In en, this message translates to:
  /// **'Win rate'**
  String get winrate;

  /// No description provided for @worst_score.
  ///
  /// In en, this message translates to:
  /// **'Worst score'**
  String get worst_score;

  /// No description provided for @write_email.
  ///
  /// In en, this message translates to:
  /// **'Write an email'**
  String get write_email;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @yesterday_at.
  ///
  /// In en, this message translates to:
  /// **'Yesterday at'**
  String get yesterday_at;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
