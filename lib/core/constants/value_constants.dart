import 'package:new_version_plus/new_version_plus.dart';

/// URL to the LIQUID website
const String LIQUID_WEBSITE_URL = 'https://liquid-dev.de/';

/// URL to the legal section on the LIQUID website
const String LIQUID_WEBSITE_LEGAL_URL = 'https://liquid-dev.de/legal';

/// URL to the Tallee privacy policy on the LIQUID website
const String LIQUID_WEBSITE_TALLEE_PRIVACY_POLICY_URL =
    'https://liquid-dev.de/tallee/privacy';

/// URL to the LIQUID github organization profile
const String LIQUID_GITHUB_URL = 'https://github.com/liquiddevelopmentde';

/// URL to the public Tallee app repository on GitHub
const String TALLEE_GITHUB_REPO_URL =
    'https://github.com/liquiddevelopmentde/tallee-app';

/// Email for contacting LIQUID
const String LIQUID_CONTACT_EMAIL = 'hello@liquid-dev.de';

/// Threshold for fuzzy search
const double FUZZY_SEARCH_THRESHOLD = 60.0;

const int _MINIMUM_SKELETON_MS = 250;

/// Minimum duration of all app skeletons
const Duration MINIMUM_SKELETON_DURATION = Duration(
  milliseconds: _MINIMUM_SKELETON_MS,
);

/// Delay before navigating to a view after opening the app
const Duration OPEN_WITH_NAVIGATION_DELAY = Duration(
  milliseconds: _MINIMUM_SKELETON_MS + 200,
);

/// Fade transition duration for splash-screen to app animation
const Duration FADE_TRANSITION_DURATION = Duration(milliseconds: 200);

/// Maximum length for player names
const int MAX_PLAYER_NAME_LENGTH = 32;

/// Maximum length for group names
const int MAX_GROUP_NAME_LENGTH = 32;

/// Maximum length for match names
const int MAX_MATCH_NAME_LENGTH = 32;

/// Maximum length for game names
const int MAX_GAME_NAME_LENGTH = 32;

/// Maximum length for team names
const int MAX_TEAM_NAME_LENGTH = 32;

/// Maximum length for game descriptions
const int MAX_GAME_DESCRIPTION_LENGTH = 256;

/// Maximum length for player descriptions
const int MAX_PLAYER_DESCRIPTION_LENGTH = 256;

/// Maximum length for group descriptions
const int MAX_GROUP_DESCRIPTION_LENGTH = 256;

/// Maximum length for feedback message
const int MAX_FEEDBACK_MESSAGE_LENGTH = 1000;

/// Range for score input
const ({int min, int max}) SCORE_INPUT_BOUNDARIES = (min: -99999, max: 99999);

/// Range for live input
const ({int min, int max}) LIVE_INPUT_BOUNDARIES = (min: 0, max: 99);

/// Schema version of the whole app data
const int APP_DATA_SCHEMA_VERSION = 1;

/// Schema version of the match data
const int MATCH_DATA_SCHEMA_VERSION = 1;

/// File extension for match files
const String MATCH_FILE_EXTENSION = 'tallee';

/// File extension for app data
const String APP_DATA_FILE_EXTENSION = 'json';

/// Version checking object
final newVersionPlus = NewVersionPlus(
  iOSAppStoreCountry: 'de',
  androidPlayStoreCountry: 'de',
);
