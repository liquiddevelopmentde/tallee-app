import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:rate_my_app/rate_my_app.dart';
import 'package:tallee/core/enums.dart';

/// The current environment.
// ignore: non_constant_identifier_names
AppEnvironment ENVIRONMENT = kDebugMode
    ? AppEnvironment.development
    : AppEnvironment.testing;

// ignore: non_constant_identifier_names
bool get IS_PROD_ENV => ENVIRONMENT == AppEnvironment.production;
// ignore: non_constant_identifier_names
bool get IS_DEV_ENV =>
    ENVIRONMENT == AppEnvironment.development || appFlavor == 'dev';
// ignore: non_constant_identifier_names
bool get IS_TEST_ENV => ENVIRONMENT == AppEnvironment.testing;

// Config for rate my app package.
// ignore: non_constant_identifier_names
final RateMyApp RATE_MY_APP = RateMyApp(
  minDays: 7,
  minLaunches: 10,
  remindDays: 7,
  remindLaunches: 10,
  googlePlayIdentifier: '',
  appStoreIdentifier: '',
);
