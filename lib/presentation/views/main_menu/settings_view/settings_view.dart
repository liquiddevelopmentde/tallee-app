import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tallee/core/constants/configs.dart';
import 'package:tallee/core/constants/constants.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_sheet_route.dart';
import 'package:tallee/presentation/utils/navigation/route_names.dart';
import 'package:tallee/presentation/views/main_menu/settings_view/data_management_view.dart';
import 'package:tallee/presentation/views/main_menu/settings_view/feedback_form_view.dart';
import 'package:tallee/presentation/views/main_menu/settings_view/licenses/licenses_view.dart';
import 'package:tallee/presentation/views/news/news_view.dart';
import 'package:tallee/presentation/views/onboarding_view.dart';
import 'package:tallee/presentation/widgets/bottom_sheet/custom_bottom_sheet.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/presentation/widgets/custom_adaptive_switch.dart';
import 'package:tallee/presentation/widgets/dialog/custom_alert_dialog.dart';
import 'package:tallee/presentation/widgets/tiles/settings_list_tile.dart';
import 'package:tallee/services/package_info_service.dart';
import 'package:tallee/services/shared_preferences_service.dart';
import 'package:tallee/state/showcase_provider.dart';
import 'package:tallee/state/theme_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsView extends StatefulWidget {
  /// The settings view of the application, allowing users to manage data
  /// and view legal information.
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final PackageInfo packageInfo = PackageInfoService.info;

  bool isOnlineSharingEnabled = false;

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  String get formattedVersion => IS_PROD_ENV
      ? 'v${packageInfo.version} (${packageInfo.buildNumber})'
      : 'v${packageInfo.version}-${ENVIRONMENT.tag} (${packageInfo.buildNumber})';

  String get rawSemVer => IS_PROD_ENV
      ? '${packageInfo.version}+${packageInfo.buildNumber}'
      : '${packageInfo.version}-${ENVIRONMENT.tag}+${packageInfo.buildNumber}';

  bool get showDeveloperOptions => IS_DEV_ENV;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return ScaffoldMessenger(
      child: Builder(
        builder: (scaffoldMessengerContext) => Scaffold(
          appBar: AppBar(title: Text(loc.settings)),
          backgroundColor: context.talleeColors.backgroundColor,
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 10, bottom: 10),
                  child: Text(
                    textAlign: TextAlign.start,
                    loc.general,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Theme selection tile
                SettingsListTile(
                  title: loc.theme,
                  icon: Icons.brightness_6_rounded,
                  suffixWidget: Row(
                    spacing: 10,
                    children: [
                      Text(
                        getThemeModeLabel(
                          loc,
                          context.watch<ThemeProvider>().themeMode,
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                  onPressed: () => showThemeModeSheet(loc),
                ),

                // Online sharing tile
                SettingsListTile(
                  title: loc.online_sharing_title,
                  icon: Icons.cloud,
                  description: loc.online_sharing_info_text,
                  suffixWidget: CustomAdaptiveSwitch(
                    value: isOnlineSharingEnabled,
                    onChanged: (value) async {
                      setState(() {
                        isOnlineSharingEnabled = value;
                      });
                      SharedPreferencesService.sharingConsent = value;
                    },
                  ),
                ),

                // Show app walkthrough tile
                SettingsListTile(
                  title: loc.start_onboarding,
                  icon: Icons.explore,
                  suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () {
                    context.read<ShowcaseProvider>().restartTour();
                    Navigator.of(context).pop(0);
                  },
                ),

                // Data & backup tile
                SettingsListTile(
                  title: loc.data_backup,
                  icon: Icons.storage_rounded,
                  suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () {
                    Navigator.of(context).push(
                      adaptivePageRoute(
                        settings: const RouteSettings(
                          name: RouteNames.dataManagementView,
                        ),
                        builder: (context) => const DataManagementView(),
                      ),
                    );
                  },
                ),

                // Feedback & contribution heading
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 10, bottom: 10),
                  child: Text(
                    textAlign: TextAlign.start,
                    loc.feedback_and_contribution,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Send feedback tile
                SettingsListTile(
                  title: loc.send_feedback,
                  icon: Icons.chat_bubble_outline_rounded,
                  suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () async {
                    final result = await Navigator.push<bool>(
                      context,
                      adaptivePageRoute(
                        settings: const RouteSettings(
                          name: RouteNames.feedbackFormView,
                        ),
                        fullscreenDialog: true,
                        builder: (context) => const FeedbackFormView(),
                      ),
                    );
                    if (result == true && scaffoldMessengerContext.mounted) {
                      scaffoldMessengerContext.showSnackBar(
                        message: loc.thank_you_for_feedback,
                      );
                    }
                  },
                ),

                // Contribute tile
                SettingsListTile(
                  title: loc.contribute,
                  icon: Icons.code_rounded,
                  description: loc.contribute_description,
                  suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () async => await launchUrl(
                    Uri.parse(TALLEE_GITHUB_REPO_URL),
                    mode: LaunchMode.externalApplication,
                  ),
                ),

                if (showDeveloperOptions) ...[
                  // Developer options heading
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 16,
                      top: 10,
                      bottom: 10,
                    ),
                    child: Text(
                      textAlign: TextAlign.start,
                      loc.dev_options,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // What's new tile
                  SettingsListTile(
                    title: loc.dev_show_whats_new,
                    icon: Icons.newspaper,
                    suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).push(
                        adaptiveSheetRoute(
                          builder: (context) => const NewsView(),
                        ),
                      );
                    },
                  ),

                  // Trigger app intro
                  SettingsListTile(
                    title: loc.dev_show_onboarding,
                    icon: Icons.app_registration,
                    suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).push(
                        adaptiveSheetRoute(
                          builder: (context) => OnboardingView(
                            onCompleted: () => Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pop(),
                          ),
                        ),
                      );
                    },
                  ),

                  // Reset shared preferences
                  SettingsListTile(
                    title: loc.dev_reset_user_preferences,
                    description: loc.dev_reset_user_preferences_description,
                    icon: Icons.restart_alt,
                    suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                    onPressed: () => confirmPreferenceDeletion(
                      scaffoldMessengerContext,
                      title: loc.dev_reset_user_preferences,
                      description: loc.dev_reset_user_preferences_description,
                      successMessage: loc.dev_preferences_reset,
                      deleteCallback: () async {
                        SharedPreferencesService.resetUserPreferences();
                        await loadSettings();
                      },
                    ),
                  ),

                  // Clear all shared preferences
                  SettingsListTile(
                    title: loc.dev_reset_all_preferences,
                    description: loc.dev_reset_all_preferences_description,
                    icon: Icons.reset_tv,
                    suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                    onPressed: () => confirmPreferenceDeletion(
                      scaffoldMessengerContext,
                      title: loc.dev_reset_all_preferences,
                      description: loc.dev_reset_all_preferences_description,
                      successMessage: loc.dev_all_preferences_resetted,
                      deleteCallback: () async {
                        await SharedPreferencesService.resetAllPreferences();
                        await loadSettings();
                      },
                    ),
                  ),
                ],

                // Legal heading
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 10, bottom: 10),
                  child: Text(
                    textAlign: TextAlign.start,
                    loc.legal,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Licenses tile
                SettingsListTile(
                  title: loc.licenses,
                  icon: Icons.insert_drive_file,
                  suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () {
                    Navigator.of(context).push(
                      adaptivePageRoute(
                        settings: const RouteSettings(
                          name: RouteNames.licensesView,
                        ),
                        builder: (context) => const LicensesView(),
                      ),
                    );
                  },
                ),

                // Legal notice tile
                SettingsListTile(
                  title: loc.legal_notice,
                  icon: Icons.account_balance_sharp,
                  suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () async =>
                      await launchUrl(Uri.parse(LIQUID_WEBSITE_LEGAL_URL)),
                ),

                // Privacy policy tile
                SettingsListTile(
                  title: loc.privacy_policy,
                  icon: Icons.gpp_good_rounded,
                  suffixWidget: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () async => await launchUrl(
                    Uri.parse(LIQUID_WEBSITE_TALLEE_PRIVACY_POLICY_URL),
                  ),
                ),

                // Socials & copyright
                Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 20),
                  child: Center(
                    child: Column(
                      spacing: 4,
                      children: [
                        // Scoial icons
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 10,
                            children: [
                              // Website
                              HapticIconButton(
                                icon: const Icon(Icons.language),
                                onPressed: () {
                                  launchUrl(Uri.parse(LIQUID_WEBSITE_URL));
                                },
                              ),

                              // Github
                              HapticIconButton(
                                icon: const FaIcon(FontAwesomeIcons.github),
                                onPressed: () {
                                  launchUrl(Uri.parse(LIQUID_GITHUB_URL));
                                },
                              ),

                              // Mail
                              HapticIconButton(
                                icon: Icon(
                                  Platform.isIOS
                                      ? CupertinoIcons.mail_solid
                                      : Icons.email,
                                ),
                                onPressed: () {
                                  launchUrl(
                                    Uri.parse('mailto:$LIQUID_CONTACT_EMAIL'),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        // Copyright
                        Text(
                          '© ${DateFormat('yyyy').format(DateTime.now())} Liquid Development',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        // App version
                        GestureDetector(
                          onTap: () => copyVersionToClipboard(
                            scaffoldMessengerContext,
                            rawSemVer,
                          ),
                          onLongPress: () => copyVersionToClipboard(
                            scaffoldMessengerContext,
                            rawSemVer,
                          ),
                          child: Text(
                            formattedVersion,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void copyVersionToClipboard(
    BuildContext scaffoldMessengerContext,
    String rawSemVer,
  ) {
    Clipboard.setData(ClipboardData(text: rawSemVer));
    Haptics.lightImpact();
    final loc = AppLocalizations.of(context);
    scaffoldMessengerContext.showSnackBar(
      message: loc.version_copied_to_clipboard,
    );
  }

  /// Shows a sheet for selecting the theme mode
  void showThemeModeSheet(AppLocalizations loc) {
    CustomBottomSheet.show(
      context: context,
      builder: (BuildContext context) => SelectionSheet<ThemeMode>(
        title: loc.theme,
        description: loc.select_a_theme_description,
        values: ThemeMode.values,
        selectedValue: context.watch<ThemeProvider>().themeMode,
        onValueUpdated: (ThemeMode? tm) =>
            context.read<ThemeProvider>().setThemeMode(tm!),
        labelBuilder: (BuildContext ctx, ThemeMode tm) =>
            getThemeModeLabel(loc, tm),
        leadingBuilder: (ThemeMode tm) => Icon(
          getThemeModeIcon(tm),
          size: 20,
          color: context.talleeColors.textColor,
        ),
      ),
    );
  }

  /// Returns the correct icon for the given [mode].
  IconData getThemeModeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.system:
        return Icons.contrast;
    }
  }

  /// Returns the correct localized String for the given [mode].
  String getThemeModeLabel(AppLocalizations loc, ThemeMode mode) =>
      switch (mode) {
        ThemeMode.system => loc.theme_system,
        ThemeMode.dark => loc.theme_dark,
        ThemeMode.light => loc.theme_light,
      };

  Future<void> loadSettings() async {
    context.read<ThemeProvider>().reload();
    final onlineSharing = SharedPreferencesService.sharingConsent;
    setState(() {
      isOnlineSharingEnabled = onlineSharing ?? false;
    });
  }

  /// Asks for confirmation with [title] and [description], then runs
  /// [deleteCallback] and shows [successMessage].
  Future<void> confirmPreferenceDeletion(
    BuildContext context, {
    required String title,
    required String description,
    required String successMessage,
    required Future<void> Function() deleteCallback,
  }) async {
    final loc = AppLocalizations.of(context);

    final confirmed = await showDialog<bool?>(
      context: context,
      builder: (context) => CustomAlertDialog(
        title: title,
        content: Text(description, overflow: TextOverflow.visible),
        actions: [
          CustomDialogAction(
            onPressed: () => Navigator.of(context).pop(true),
            accent: ButtonAccent.destructive,
            text: loc.delete,
          ),
          CustomDialogAction(
            onPressed: () => Navigator.of(context).pop(false),
            buttonType: ButtonType.secondary,
            text: loc.cancel,
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await deleteCallback();
    if (!context.mounted) return;
    context.showSnackBar(message: successMessage);
  }
}
