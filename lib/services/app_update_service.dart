import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:in_app_update/in_app_update.dart';
import 'package:tallee/services/package_info_service.dart';

class AppUpdateService {
  static final String _appIdentifier = PackageInfoService.info.packageName;

  /// Returns the store URL if a newer version is available, otherwise null.
  static Future<Uri?> getUpdateUri() async {
    print(_appIdentifier);
    if (Platform.isAndroid) return await _getAndroidUpdateUri();
    if (Platform.isIOS) return await _getIosUpdateUri();
    return null;
  }

  /// Checks if the app store version is newer than the installed version.
  /// Returns the URI of the store page, if an update is availalbe, else null.
  static Future<Uri?> _getIosUpdateUri() async {
    final response = await http.get(
      Uri.parse(
        'https://itunes.apple.com/lookup?bundleId=$_appIdentifier&country=de',
      ),
    );
    if (response.statusCode != 200) return null;

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final results = json['results'] as List;
    if (results.isEmpty) return null;

    final app = results.first as Map<String, dynamic>;
    final storeVersion = app['version'] as String;
    final localVersion = PackageInfoService.info.version;

    if (!_isNewer(storeVersion, localVersion)) return null;
    return Uri.parse(app['trackViewUrl'] as String);
  }

  /// Checks if the play store version is newer than the installed version.
  /// Returns the URI of the store page, if an update is availalbe, else null.
  static Future<Uri?> _getAndroidUpdateUri() async {
    try {
      final info = await InAppUpdate.checkForUpdate();
      if (info.updateAvailability != UpdateAvailability.updateAvailable) {
        return null;
      }
    } on PlatformException {
      return null;
    }
    return Uri.parse(
      'https://play.google.com/store/apps/details?id=$_appIdentifier',
    );
  }

  /// Whether the major.minor.patch [storeVersion] is newer than
  /// [localVersion].
  static bool _isNewer(String storeVersion, String localVersion) {
    final store = storeVersion.split('.').map(int.parse).toList();
    final local = localVersion.split('.').map(int.parse).toList();

    for (var i = 0; i < store.length && i < local.length; i++) {
      if (store[i] != local[i]) return store[i] > local[i];
    }
    return false;
  }
}
