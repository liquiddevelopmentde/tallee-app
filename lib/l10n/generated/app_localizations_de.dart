// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get active_matches => 'Aktive Spiele';

  @override
  String get add_team => 'Team hinzufügen';

  @override
  String get add_to_favourites => 'Zu Favoriten hinzufügen';

  @override
  String get all => 'Alle';

  @override
  String get all_players => 'Alle Spieler:innen';

  @override
  String get all_players_associated =>
      'Alle Spieler:innen erfolgreich verknüpft';

  @override
  String get all_players_selected => 'Alle Spieler:innen ausgewählt';

  @override
  String get all_time => 'Gesamter Zeitraum';

  @override
  String get app_name => 'Tallee';

  @override
  String get ascending => 'Aufsteigend';

  @override
  String get associate_game => 'Spielvorlage verknüpfen';

  @override
  String get associate_group => 'Gruppe verknüpfen';

  @override
  String get associate_players => 'Spieler:innen verknüpfen';

  @override
  String get average_score => 'Durchschnittliche Punktzahl';

  @override
  String get best_player => 'Beste:r Spieler:in';

  @override
  String get best_score => 'Beste Punktzahl';

  @override
  String get camera_error =>
      'Beim Zugriff auf die Kamera ist ein Fehler aufgetreten.';

  @override
  String get camera_permission_denied =>
      'Kamerazugriff wird zum Scannen von QR-Codes benötigt. Bitte erlaube den Kamerazugriff in den Einstellungen.';

  @override
  String get camera_unsupported =>
      'Das Scannen von QR-Codes wird auf diesem Gerät nicht unterstützt.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get choose_color_description =>
      'Wähle eine Farbe für die Spielvorlage.';

  @override
  String get choose_date_range => 'Datumsbereich auswählen';

  @override
  String get choose_game => 'Spielvorlage wählen';

  @override
  String get choose_group => 'Gruppe wählen';

  @override
  String get choose_match_file => 'Spieldatei auswählen';

  @override
  String get choose_other_file => 'Bitte wähle eine andere Datei aus.';

  @override
  String get choose_ruleset_description =>
      'Wähle das Regelwerk, mit dem du spielen möchtest.';

  @override
  String get choose_scopes => 'Bereiche wählen';

  @override
  String get choose_timeframes => 'Zeiträume wählen';

  @override
  String get choose_types => 'Typen wählen';

  @override
  String get close => 'Schließen';

  @override
  String get code_copied => 'Code in die Zwischenablage kopiert';

  @override
  String get code_pasted_from_clipboard =>
      'Code aus der Zwischenablage eingefügt';

  @override
  String get color => 'Farbe';

  @override
  String get color_blue => 'Blau';

  @override
  String get color_green => 'Grün';

  @override
  String get color_orange => 'Orange';

  @override
  String get color_pink => 'Rosa';

  @override
  String get color_purple => 'Lila';

  @override
  String get color_red => 'Rot';

  @override
  String get color_teal => 'Türkis';

  @override
  String get color_yellow => 'Gelb';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get contact_us_through_mail =>
      'Kontaktiere uns gerne direkt per E-Mail, damit wir dein Problem lösen können!';

  @override
  String get continue_ => 'Weiter';

  @override
  String get contribute => 'Mitwirken';

  @override
  String get contribute_description =>
      'Tallee wird offen entwickelt. Hier kommst du zum Repository, um Bugs zu melden, Features vorzuschlagen oder selbst Code beizutragen.';

  @override
  String get copy_code => 'Code kopieren';

  @override
  String could_not_add_player(String playerName) {
    return 'Spieler:in $playerName konnte nicht hinzugefügt werden';
  }

  @override
  String get create_as_new => 'Neu erstellen';

  @override
  String get create_game => 'Spielvorlage erstellen';

  @override
  String get create_group => 'Gruppe erstellen';

  @override
  String get create_match => 'Spiel erstellen';

  @override
  String get create_new_group => 'Neue Gruppe erstellen';

  @override
  String get create_new_match => 'Neues Spiel erstellen';

  @override
  String get create_statistic => 'Statistik erstellen';

  @override
  String get create_teams => 'Teams erstellen';

  @override
  String get created_on => 'Erstellt am';

  @override
  String get creation_date => 'Erstellungsdatum';

  @override
  String get custom => 'Benutzerdefiniert';

  @override
  String get danger_zone => 'Gefahrenzone';

  @override
  String get data_backup => 'Daten & Backup';

  @override
  String get data_successfully_deleted => 'Daten erfolgreich gelöscht';

  @override
  String get data_successfully_exported => 'Daten erfolgreich exportiert';

  @override
  String get data_successfully_imported => 'Daten erfolgreich importiert';

  @override
  String get data_transfer => 'Datentransfer';

  @override
  String get data_transfer_description =>
      'Exportiere und importiere alle deine Spiele, Spieler:innen, Gruppen, Spielvorlagen und Statistiken in eine Datei. Dies dient als Backup oder zum Übertragen der Daten auf ein neues Gerät. Um deine Spiele mit Freunden zu teilen, öffne ein Spiel und wähle „Teilen“.';

  @override
  String days_ago(Object count) {
    return 'vor $count Tagen';
  }

  @override
  String get delete => 'Löschen';

  @override
  String get delete_all_data => 'Alle Daten löschen';

  @override
  String get delete_app_data_description =>
      'Lösche all deine lokalen Daten. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get delete_game => 'Spielvorlage löschen';

  @override
  String delete_game_with_matches_warning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'werden $count Spiele',
      one: 'wird 1 Spiel',
    );
    return 'Wenn du diese Spielvorlage löschst, $_temp0 mit dieser Spielvorlage ebenfalls gelöscht.';
  }

  @override
  String get delete_group => 'Gruppe löschen';

  @override
  String get delete_group_warning_details =>
      'Dies kann nicht rückgängig gemacht werden. Die Gruppe wird aus allen Spielen entfernt, die Mitglieder bleiben jedoch weiterhin den Spielen zugeordnet.';

  @override
  String get delete_match => 'Spiel löschen';

  @override
  String get delete_player => 'Spieler:in löschen';

  @override
  String get delete_player_warning_details =>
      'Dies kann nicht rückgängig gemacht werden. Gelöschte Spieler:innen werden weiterhin in vergangenen Spielen angezeigt und in Statistiken berücksichtigt.';

  @override
  String delete_player_warning_groups_deleted(int count, String groups) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Folgende Gruppen werden ebenfalls gelöscht, weil sonst nur noch jeweils ein Mitglied übrig wäre: $groups',
      one:
          'Die Gruppe „$groups“ wird ebenfalls gelöscht, weil sonst nur noch ein Mitglied übrig wäre.',
    );
    return '$_temp0';
  }

  @override
  String get delete_statistic => 'Statistik löschen';

  @override
  String get deleted => 'Gelöscht';

  @override
  String get descending => 'Absteigend';

  @override
  String get description => 'Beschreibung';

  @override
  String get dev_all_preferences_resetted =>
      'Alle Präferenzen zurückgesetzt. Starte die App neu, um alle Änderungen zu übernehmen.';

  @override
  String get dev_options => 'Entwickleroptionen';

  @override
  String get dev_preferences_reset => 'Präferenzen zurückgesetzt';

  @override
  String get dev_reset_all_preferences => 'Alle Präferenzen zurücksetzen';

  @override
  String get dev_reset_all_preferences_description =>
      'Setzt alle Präferenzen zurück, inklusive App-Darstellung, Onboarding- und Tour-Fortschritt.';

  @override
  String get dev_reset_user_preferences => 'Benutzer-Präferenzen zurücksetzen';

  @override
  String get dev_reset_user_preferences_description =>
      'Setzt die Filter für Spiele und Statistken sowie die Zustimmung zum Teilen zurück.';

  @override
  String get dev_show_onboarding => 'Onboarding anzeigen';

  @override
  String get dev_show_whats_new => 'Neuigkeiten anzeigen';

  @override
  String get do_you_like_the_app => 'Gefällt dir die App?';

  @override
  String get dont_update => 'Nicht aktualisieren';

  @override
  String get drag_to_set_placement => 'Ziehen, um die Platzierung festzulegen';

  @override
  String get duplicate => 'Duplizieren';

  @override
  String get edit_game => 'Spielvorlage bearbeiten';

  @override
  String get edit_group => 'Gruppe bearbeiten';

  @override
  String get edit_match => 'Spiel bearbeiten';

  @override
  String get edit_player => 'Spieler:in bearbeiten';

  @override
  String get email => 'E-Mail-Adresse';

  @override
  String get enable => 'Aktivieren';

  @override
  String get end_match => 'Spiel beenden';

  @override
  String get enter_results => 'Ergebnisse eintragen';

  @override
  String get error_creating_game =>
      'Fehler beim Erstellen der Spielvorlage. Bitte versuche es erneut.';

  @override
  String get error_creating_group =>
      'Fehler beim Erstellen der Gruppe. Bitte versuche es erneut.';

  @override
  String get error_creating_match =>
      'Fehler beim Erstellen des Spiels. Bitte versuche es erneut.';

  @override
  String get error_deleting_data =>
      'Fehler beim Löschen der Daten. Bitte versuche es erneut.';

  @override
  String get error_deleting_game =>
      'Fehler beim Löschen der Spielvorlage. Bitte versuche es erneut.';

  @override
  String get error_deleting_group =>
      'Fehler beim Löschen der Gruppe. Bitte versuche es erneut.';

  @override
  String get error_deleting_match =>
      'Fehler beim Löschen des Spiels. Bitte versuche es erneut.';

  @override
  String get error_editing_game =>
      'Fehler beim Bearbeiten der Spielvorlage. Bitte versuche es erneut.';

  @override
  String get error_editing_group =>
      'Fehler beim Bearbeiten der Gruppe. Bitte versuche es erneut.';

  @override
  String get error_editing_match =>
      'Fehler beim Bearbeiten des Spiels. Bitte versuche es erneut.';

  @override
  String get error_editing_player =>
      'Fehler beim Bearbeiten des/der Spieler:in. Bitte versuche es erneut.';

  @override
  String error_loading_match(String error) {
    return 'Fehler beim Laden des Spiels: $error';
  }

  @override
  String get error_reading_file => 'Fehler beim Lesen der Datei';

  @override
  String get error_report_hint =>
      'Bitte beschreibe die Schritte, die du vor dem Fehler durchgeführt hast, und in welcher Form dieser aufgetreten ist';

  @override
  String get error_report_info_text =>
      'Das Melden eines Fehlers hilft uns, Probleme in Tallee zu finden und zu beheben!';

  @override
  String get error_saving_results =>
      'Fehler beim Speichern der Ergebnisse. Bitte versuche es erneut.';

  @override
  String get error_sending_feedback =>
      'Feedback konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get error_while_processing_file_try_again =>
      'Fehler beim Verarbeiten der Datei. Bitte versuche es erneut.';

  @override
  String expires_in(String time) {
    return 'Läuft ab in $time';
  }

  @override
  String get export_canceled => 'Export abgebrochen';

  @override
  String get export_data => 'Daten exportieren';

  @override
  String get favourites => 'Favoriten';

  @override
  String get feedback_and_contribution => 'Mitgestalten';

  @override
  String get feedback_hint => 'Deine Nachricht oder Kritik';

  @override
  String get feedback_info_text =>
      'Dein Feedback hilft uns, Tallee stetig zu verbessern!';

  @override
  String get file_couldnt_be_accessed =>
      'Die Datei konnte nicht geöffnet werden';

  @override
  String get file_share_instruction =>
      'Teile Spieldaten manuell in einer Datei für eine vollständig lokale Übertragung.';

  @override
  String get filter => 'Filter';

  @override
  String get finished_matches => 'Beendete Spiele';

  @override
  String get format_exception => 'Formatfehler';

  @override
  String get game => 'Spielvorlage';

  @override
  String get game_associated => 'Spielvorlage erfolgreich verknüpft';

  @override
  String get game_deleted => 'Spielvorlage gelöscht';

  @override
  String get game_filter_description =>
      'Es werden alle Statistiken angezeigt, die sich auf eine der ausgewählten Spielvorlagen beziehen.';

  @override
  String get game_name => 'Spielvorlagenname';

  @override
  String get games => 'Spielvorlagen';

  @override
  String get general => 'Allgemein';

  @override
  String get get_started => 'Los geht\'s!';

  @override
  String get group => 'Gruppe';

  @override
  String get group_associated => 'Gruppe erfolgreich verknüpft';

  @override
  String get group_deleted => 'Gruppe gelöscht';

  @override
  String get group_filter_description =>
      'Es werden alle Statistiken angezeigt, die sich auf eine der ausgewählten Gruppen beziehen.';

  @override
  String get group_members => 'Gruppenmitglieder';

  @override
  String get group_name => 'Gruppenname';

  @override
  String get groups => 'Gruppen';

  @override
  String here_is_shared_match(String matchName) {
    return 'Hier ist das geteilte Spiel „$matchName“';
  }

  @override
  String get highest_score => 'Höchste Punktzahl';

  @override
  String get highest_score_description => 'Die höchste Punktzahl gewinnt.';

  @override
  String get import_canceled => 'Import abgebrochen';

  @override
  String get import_data => 'Daten importieren';

  @override
  String get import_description =>
      'Importiere deine Tallee-Daten (.json) aus einer zuvor exportierten Datei. Dies dient zum Wiederherstellen eines Backups oder zum Übertragen von Daten auf ein neues Gerät. Um geteilte Spiele zu importieren, tippe auf das QR-Code-Symbol in der Spielansicht.';

  @override
  String get import_file_instruction =>
      'Wähle eine Spieldatei (.tallee), die aus einer anderen Tallee-App exportiert wurde, um die Daten zu importieren.';

  @override
  String get import_match => 'Spiel importieren';

  @override
  String get import_preview_description =>
      'Die folgenden Daten werden importiert';

  @override
  String get incompatible_version =>
      'Diese Datei wurde mit einer anderen Version von Tallee erstellt und kann nicht importiert werden. Bitte aktualisiere deine App und versuche es erneut.';

  @override
  String get info => 'Info';

  @override
  String get input_token_instruction =>
      'Gib einen Code ein, den eine andere Person mit Tallee erstellt hat, um das Spiel zu importieren.';

  @override
  String get invalid_email => 'Bitte gib eine gültige E-Mail-Adresse ein.';

  @override
  String get invalid_extension => 'Ungültige Dateiendung.';

  @override
  String get invalid_file => 'Ungültige Datei.';

  @override
  String get invalid_qr_code => 'Dieser QR-Code ist ungültig oder abgelaufen.';

  @override
  String get invalid_schema => 'Ungültiges Schema';

  @override
  String get invalid_token => 'Ungültiger Code';

  @override
  String get last_180_days => 'Letzte 180 Tage';

  @override
  String get last_30_days => 'Letzte 30 Tage';

  @override
  String get last_7_days => 'Letzte 7 Tage';

  @override
  String get last_90_days => 'Letzte 90 Tage';

  @override
  String get last_played => 'Zuletzt gespielt';

  @override
  String get last_year => 'Letztes Jahr';

  @override
  String get later => 'Später';

  @override
  String get legal => 'Rechtliches';

  @override
  String get legal_notice => 'Impressum';

  @override
  String get licenses => 'Lizenzen';

  @override
  String lives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leben',
      one: 'Leben',
    );
    return '$_temp0';
  }

  @override
  String get lives_description =>
      'Wer am Ende noch mindestens ein Leben hat, gewinnt.';

  @override
  String get loading => 'Lädt...';

  @override
  String get loading_match => 'Lade Spiel...';

  @override
  String get loser => 'Verlierer:in';

  @override
  String get loser_description => 'Wähle eine:n Verlierer:in aus.';

  @override
  String get lowest_score => 'Niedrigste Punktzahl';

  @override
  String get lowest_score_description => 'Die niedrigste Punktzahl gewinnt.';

  @override
  String get manage_members => 'Mitglieder bearbeiten';

  @override
  String get match => 'Spiel';

  @override
  String get match_deleted => 'Spiel gelöscht';

  @override
  String get match_in_progress => 'Spiel läuft...';

  @override
  String get match_name => 'Spieltitel';

  @override
  String get match_not_ended_share_warning =>
      'Spiele können erst geteilt werden, wenn sie beendet wurden.';

  @override
  String get match_receive => 'Spiel empfangen';

  @override
  String get match_share => 'Spiel teilen';

  @override
  String get matches => 'Spiele';

  @override
  String get matches_played => 'Spiele gespielt';

  @override
  String get matches_won => 'Spiele gewonnen';

  @override
  String get member => 'Mitglied';

  @override
  String get members => 'Mitglieder';

  @override
  String get name => 'Name';

  @override
  String get names_or_descriptions_too_long =>
      'Die Daten enthalten zu lange Namen oder Beschreibungen.';

  @override
  String get network_error =>
      'Netzwerkfehler. Bitte überprüfe deine Verbindung.';

  @override
  String get new_game_will_be_created => 'Neue Spielvorlage wird erstellt';

  @override
  String get new_group_will_be_created => 'Neue Gruppe wird erstellt';

  @override
  String new_players_will_be_created(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Spieler:innen werden erstellt',
      one: '1 neue Spieler:in wird erstellt',
    );
    return '$_temp0';
  }

  @override
  String get next => 'Weiter';

  @override
  String get no => 'Nein';

  @override
  String get no_data_to_export => 'Keine Daten zum Exportieren';

  @override
  String get no_games => 'Keine Spielvorlagen';

  @override
  String get no_games_created_yet =>
      'Du hast bisher noch keine Spielvorlagen erstellt. Erstelle eine neue Spielvoralge, damit sie hier angezeigt wird.';

  @override
  String get no_games_created_yet_plus =>
      'Du hast bisher noch keine Spielvorlagen erstellt. Erstelle eine neue Spielvorlage über den Button oben rechts, damit sie hier angezeigt wird.';

  @override
  String get no_groups => 'Keine Gruppen';

  @override
  String get no_groups_created_yet =>
      'Du hast bisher noch keine Gruppen erstellt. Erstelle eine neue Gruppe, damit sie hier angezeigt wird.';

  @override
  String get no_groups_created_yet_plus =>
      'Du hast bisher noch keine Gruppen erstellt. Erstelle eine neue Gruppe über den Button oben rechts, damit sie hier angezeigt wird.';

  @override
  String get no_license_text_available => 'Kein Lizenztext verfügbar';

  @override
  String get no_matches => 'Keine Spiele';

  @override
  String get no_matches_created_yet =>
      'Du hast bisher noch keine Spiele erstellt. Erstelle ein neues Spiel, damit es hier angezeigt wird.';

  @override
  String get no_matches_played_yet => 'Noch kein Spiel gespielt';

  @override
  String get no_matching_local_game_found =>
      'Keine passende lokale Spielvorlage gefunden. Eine neue wird erstellt.';

  @override
  String get no_matching_local_group_found =>
      'Keine passende lokale Gruppe gefunden. Eine neue Gruppe wird erstellt.';

  @override
  String get no_players => 'Keine Spieler:innen';

  @override
  String get no_players_available => 'Keine Spieler:innen verfügbar';

  @override
  String get no_players_created_yet =>
      'Du hast bisher noch keine Spieler:innen erstellt.';

  @override
  String get no_players_found_with_that_name =>
      'Keine:n Spieler:in mit diesem Namen gefunden';

  @override
  String get no_players_selected => 'Keine Spieler:innen ausgewählt';

  @override
  String get no_results => 'Keine Treffer';

  @override
  String get no_results_entered_yet => 'Noch keine Ergebnisse eingetragen';

  @override
  String get no_statistics => 'Keine Statistiken';

  @override
  String get no_statistics_created_yet =>
      'Du hast bisher noch keine Statistiken erstellt. Erstelle eine neue Statistik, damit sie hier angezeigt wird.';

  @override
  String get no_statistics_with_filter =>
      'Keine Statistiken mit den ausgewählten Filteroptionen';

  @override
  String get no_suitable_matches_yet => 'Noch keine passenden Spiele';

  @override
  String get no_teams_available => 'Keine Teams verfügbar';

  @override
  String get no_type_selected_yet => 'Noch kein Typ ausgewählt';

  @override
  String get none => 'Kein';

  @override
  String get none_group => 'Keine';

  @override
  String get not_part_of_any_group => 'Noch keiner Gruppe hinzugefügt';

  @override
  String get ok => 'OK';

  @override
  String get onboarding_groups_teams_desc =>
      'Organisiere deine Spielrunde in Gruppen und teile Spieler:innen in Teams ein.';

  @override
  String get onboarding_groups_teams_title => 'Gruppen & Teams';

  @override
  String get onboarding_privacy_desc =>
      'Teile Spiele ganz einfach per QR-Code oder exportiere bestimmte Spiele und vollständige Backups als lokale Dateien.';

  @override
  String get onboarding_privacy_title => 'Teilen & Backup';

  @override
  String get onboarding_rulesets_desc =>
      'Erstelle eigene Spielvorlagen und wähle das passende Regelwerk: Höchste Punktzahl, Leben, Platzierung und mehr.';

  @override
  String get onboarding_rulesets_title => 'Flexible Regelwerke';

  @override
  String get onboarding_statistics_desc =>
      'Erhalte Einblicke in deine Spiele mit Statistiken, die individuell auf deine Bedürfnisse zugeschnitten sind.';

  @override
  String get onboarding_statistics_title => 'Spielstatistiken';

  @override
  String get onboarding_welcome_desc =>
      'Dein Begleiter für Spieleabende. Erfasse Spiele, verfolge Ergebnisse und verwalte deine Spielhistorie.';

  @override
  String get onboarding_welcome_title => 'Willkommen bei Tallee';

  @override
  String get online_sharing_consent_text =>
      'Damit andere dein Spiel laden können, müssen die Spieldaten an unseren Server übertragen werden. Der Code ist nur vorübergehend gültig und die Daten werden nach 10 Minuten automatisch gelöscht. Möchtest du das Teilen über unsere Server aktivieren?';

  @override
  String get online_sharing_disabled => 'Online-Teilen ist deaktiviert';

  @override
  String get online_sharing_info_text =>
      'Für das Teilen von Spielen per QR-Code oder Code stellt die App eine Verbindung zu externen Servern her. Zum Schutz deiner Daten ist diese Funktion standardmäßig deaktiviert. Alle übertragenen Daten werden nach 10 Minuten automatisch gelöscht. Du kannst Spiele auch lokal als Datei teilen.';

  @override
  String get online_sharing_title => 'Online-Teilen aktivieren';

  @override
  String get open_settings => 'Einstellungen öffnen';

  @override
  String get optional => 'optional';

  @override
  String pair(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Paare',
      one: 'Paar',
    );
    return '$_temp0';
  }

  @override
  String get parsing_error =>
      'Fehler beim Verarbeiten der Daten. Bitte versuche es später erneut.';

  @override
  String get place => 'Platz';

  @override
  String get placement => 'Platzierung';

  @override
  String get placement_description =>
      'Ordne alle Spieler:innen vom ersten bis zum letzten Platz.';

  @override
  String get played_matches => 'Gespielte Spiele';

  @override
  String player_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spieler:innen',
      one: '1 Spieler:in',
    );
    return '$_temp0';
  }

  @override
  String get player_name => 'Name des/der Spieler:in';

  @override
  String get player_profile => 'Spieler:in-Profil';

  @override
  String get players => 'Spieler:innen';

  @override
  String get point => 'Punkt';

  @override
  String get points => 'Punkte';

  @override
  String get preview => 'Vorschau';

  @override
  String get preview_match => 'Spielvorschau';

  @override
  String get privacy_policy => 'Datenschutzerklärung';

  @override
  String get qr_code_expired => 'QR-Code abgelaufen';

  @override
  String get qr_code_parsing_error =>
      'Der gescannte Code enthält keine gültigen Spieldaten.';

  @override
  String get random_color => 'Zufällige Farbe';

  @override
  String get remove_from_favourites => 'Aus Favoriten entfernen';

  @override
  String get report_error => 'Fehler melden';

  @override
  String get required => 'erforderlich';

  @override
  String get reset_filter => 'Filter zurücksetzen';

  @override
  String get results => 'Ergebnisse';

  @override
  String get ruleset => 'Regelwerk';

  @override
  String get save_changes => 'Änderungen speichern';

  @override
  String get save_file => 'Datei speichern';

  @override
  String get save_match => 'Spiel speichern';

  @override
  String get scan_qr_code_instruction =>
      'Scanne den QR-Code mit einer anderen Tallee-App, um das Spiel zu teilen.';

  @override
  String get scan_qr_receive_instruction =>
      'Scanne den QR-Code einer anderen Tallee-App, um das Spiel zu empfangen.';

  @override
  String get scope => 'Bereich';

  @override
  String get search_for_games => 'Nach Spielvorlagen suchen';

  @override
  String get search_for_groups => 'Nach Gruppen suchen';

  @override
  String get search_for_players => 'Nach Spieler:innen suchen';

  @override
  String get search_for_scopes => 'Nach Bereichen suchen';

  @override
  String get search_for_timeframes => 'Nach Zeiträumen suchen';

  @override
  String get search_for_types => 'Nach Typen suchen';

  @override
  String get select_a_color_description =>
      'Wähle die Anzeigefarbe für deine Statistik aus.';

  @override
  String get select_a_group_color_description =>
      'Wähle die Anzeigefarbe für deine Gruppe aus.';

  @override
  String get select_a_scope => 'Bereich wählen';

  @override
  String get select_a_scope_description =>
      'Wähle die Gruppen oder Spielvorlagen aus, auf die deine Statistik eingegrenzt werden soll.';

  @override
  String get select_a_theme_description => 'Wähle die Darstellung der App.';

  @override
  String get select_a_timeframe_description =>
      'Wähle den Zeitraum für deine Statistik aus.';

  @override
  String get select_a_type => 'Typ wählen';

  @override
  String get select_a_type_description =>
      'Wähle einen Typ für deine Statistik aus.';

  @override
  String get select_games => 'Spielvorlagen wählen';

  @override
  String get select_groups => 'Gruppen wählen';

  @override
  String get select_loser => 'Verlierer:in wählen';

  @override
  String get select_winners => 'Gewinner:innen wählen';

  @override
  String get selected_games => 'Ausgewählte Spielvorlagen';

  @override
  String get selected_groups => 'Ausgewählte Gruppen';

  @override
  String get selected_players => 'Ausgewählte Spieler:innen';

  @override
  String get send_code_instruction =>
      'Sende diesen Code an eine Person, die ebenfalls Tallee hat, um das aktuelle Spiel zu teilen.';

  @override
  String get send_feedback => 'Feedback senden';

  @override
  String get sending => 'Wird gesendet...';

  @override
  String get server_error => 'Interner Serverfehler';

  @override
  String get settings => 'Einstellungen';

  @override
  String get share => 'Teilen';

  @override
  String get share_as_qr_code_info =>
      'Damit du ein Spiel als QR-Code mit anderen teilen kannst, muss Online-Teilen aktiviert sein';

  @override
  String get share_as_token_info =>
      'Damit du ein Spiel als Code mit anderen teilen kannst, muss Online-Teilen aktiviert sein';

  @override
  String share_match_text(String code) {
    return 'Hier sind die Spieldaten für unser Spiel! Gib den Code $code in Tallee ein.';
  }

  @override
  String get share_match_title => 'Spiel teilen';

  @override
  String get share_token_format_info =>
      'Codes bestehen aus 6 alphanumerischen Zeichen.';

  @override
  String get showcase_create_game_button =>
      'Tippe auf „Spielvorlage erstellen“, sobald du bereit bist.';

  @override
  String get showcase_create_game_name =>
      'Gib der Spielvorlage hier einen Namen.';

  @override
  String get showcase_create_game_ruleset =>
      'Standardmäßig ist das Regelwerk „Gewinner“ ausgewählt, das wir für dieses Beispiel verwenden. Für andere Regelwerke tippe auf die Kachel.';

  @override
  String get showcase_create_match_button =>
      'Sobald du alle Einstellungen vorgenommen hast, tippe hier, um das Spiel zu erstellen.';

  @override
  String get showcase_create_match_game =>
      'Wähle die zuvor erstellte Spielvorlage aus, indem du hier tippst.';

  @override
  String get showcase_create_match_name => 'Gib deinem Spiel einen Namen.';

  @override
  String get showcase_create_match_players =>
      'Wähle hier die teilnehmenden Spieler:innen aus. Um neue zu erstellen, tippe nach der Namenseingabe auf das Plus-Symbol neben der Suchleiste.';

  @override
  String get showcase_game_view_create =>
      'Tippe auf die Schaltfläche unten, um eine neue Spielvorlage zu erstellen.';

  @override
  String get showcase_match_view_create =>
      'Lass uns dein erstes Spiel erfassen. Tippe dazu auf die Schaltfläche „Spiel erstellen“.';

  @override
  String get showcase_nav_game =>
      'Um ein Spiel erstellen zu können, musst du zuerst eine Spielvorlage erstellen. Lass uns damit anfangen, zum Spielvorlagen-Reiter zu wechseln.';

  @override
  String get showcase_nav_match =>
      'Da wir nun eine Spielvorlage erstellt haben, können wir zum Spiele-Reiter wechseln.';

  @override
  String get showcase_select_winner =>
      'Um die Gewinner:innen festzulegen, wähle sie einfach hier aus und tippe unten auf die Speichern-Schaltfläche.';

  @override
  String get skip => 'Überspringen';

  @override
  String get sort => 'Sortieren';

  @override
  String get sort_by => 'Sortieren nach';

  @override
  String get start_onboarding => 'Onboarding starten';

  @override
  String get statistic => 'Statistik';

  @override
  String get statistics => 'Statistiken';

  @override
  String successfully_added_player(String playerName) {
    return 'Spieler:in $playerName erfolgreich hinzugefügt';
  }

  @override
  String get successfully_processed_file => 'Datei erfolgreich verarbeitet';

  @override
  String get tap_another_player_to_create_a_pair =>
      'Tippe auf eine:n weitere:n Spieler:in, um ein Paar zu bilden';

  @override
  String get tap_import_to_continue =>
      'Tippe auf „Spiel importieren“, um fortzufahren';

  @override
  String get tap_to_browse => 'Tippen zum Durchsuchen';

  @override
  String get tap_to_choose_different_game =>
      'Tippe die Spielvorlage an, um eine andere auszuwählen';

  @override
  String get tap_to_choose_different_group =>
      'Tippe die Gruppe an, um eine andere auszuwählen';

  @override
  String get tap_to_choose_existing => 'Tippen zum manuellen Auswählen';

  @override
  String get team => 'Team';

  @override
  String get team_match => 'Teamspiel';

  @override
  String get team_matches => 'Teamspiele';

  @override
  String get teams => 'Teams';

  @override
  String get thank_you_for_feedback => 'Vielen Dank für dein Feedback!';

  @override
  String get thank_you_for_report => 'Vielen Dank für deine Fehlermeldung!';

  @override
  String get theme => 'Darstellung';

  @override
  String get theme_dark => 'Dunkel';

  @override
  String get theme_light => 'Hell';

  @override
  String get theme_system => 'System';

  @override
  String get there_are_no_games_matching_your_search =>
      'Es gibt keine Spielvorlagen, die deiner Suche entsprechen.';

  @override
  String get there_is_no_game_matching_your_search =>
      'Es gibt keine Spielvorlage, die deiner Suche entspricht.';

  @override
  String get there_is_no_group_matching_your_search =>
      'Es gibt keine Gruppe, die deiner Suche entspricht.';

  @override
  String get there_is_no_match_matching_your_filter =>
      'Es gibt kein Spiel, das deinem Filter entspricht.';

  @override
  String get there_is_no_match_matching_your_search =>
      'Es gibt kein Spiel, das deiner Suche entspricht.';

  @override
  String get this_cannot_be_undone =>
      'Dies kann nicht rückgängig gemacht werden.';

  @override
  String get tie => 'Unentschieden';

  @override
  String get timeframe => 'Zeitraum';

  @override
  String get timeframe_filter_description =>
      'Es werden alle Statistiken angezeigt, die sich auf einen der ausgewählten Zeiträume beziehen.';

  @override
  String get today => 'Heute';

  @override
  String get today_at => 'Heute um';

  @override
  String get token_expired => 'Code abgelaufen';

  @override
  String top_n(int count) {
    return 'Top $count';
  }

  @override
  String get total_losses => 'Niederlagen insgesamt';

  @override
  String get total_matches => 'Spiele insgesamt';

  @override
  String get total_score => 'Punktzahl insgesamt';

  @override
  String get total_wins => 'Siege insgesamt';

  @override
  String get tour_end_hint_content =>
      'In den Einstellungen kannst du die Tour jederzeit erneut starten.';

  @override
  String get tour_end_hint_title => 'Nicht ganz mitgekommen?';

  @override
  String get type => 'Typ';

  @override
  String get type_filter_description =>
      'Es werden alle Statistiken angezeigt, die einem der ausgewählten Typen entsprechen.';

  @override
  String get unexpected_error => 'Ein unerwarteter Fehler ist aufgetreten.';

  @override
  String get unknown_exception => 'Unbekannter Fehler';

  @override
  String get unsatisfied => 'Unzufrieden?';

  @override
  String get update_app_export_desc =>
      'Du hast nicht die neueste App-Version, was zu Problemen beim Datenimport in eine andere Tallee-App führen kann.';

  @override
  String get update_app_import_desc =>
      'Du hast nicht die neueste App-Version, was zu Problemen beim Importieren deiner Daten führen kann.';

  @override
  String get update_app_version =>
      'Bitte aktualisiert eure Apps auf die neueste Version und versucht es erneut.';

  @override
  String get update_available => 'Update verfügbar';

  @override
  String get update_available_content => 'Eine neue Version ist verfügbar.';

  @override
  String get update_features_fixes_desc =>
      'Bitte aktualisiere die App, um die neuesten Funktionen und Verbesserungen zu nutzen.';

  @override
  String get update_now => 'Jetzt aktualisieren';

  @override
  String get version => 'Version';

  @override
  String get version_copied_to_clipboard => 'Version in Zwischenablage kopiert';

  @override
  String get whats_new => 'Neuigkeiten';

  @override
  String get winner => 'Gewinner:in';

  @override
  String get winner_description =>
      'Wähle eine:n oder mehrere Gewinner:innen aus.';

  @override
  String get winrate => 'Siegquote';

  @override
  String get worst_score => 'Schlechteste Punktzahl';

  @override
  String get write_email => 'Eine E-Mail schreiben';

  @override
  String get yes => 'Ja';

  @override
  String get yesterday_at => 'Gestern um';
}
