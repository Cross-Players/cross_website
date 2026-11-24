// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:cross_website/components/site/site_cookie_banner.dart'
    deferred as _site_cookie_banner;
import 'package:cross_website/components/site/site_header.dart'
    deferred as _site_header;
import 'package:cross_website/pages/policy/gplx_policy.dart'
    deferred as _gplx_policy;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'site_cookie_banner': ClientLoader(
      (p) => _site_cookie_banner.SiteCookieBanner(lang: p['lang'] as String),
      loader: _site_cookie_banner.loadLibrary,
    ),
    'site_header': ClientLoader(
      (p) => _site_header.SiteHeader(
        lang: p['lang'] as String,
        path: p['path'] as String,
      ),
      loader: _site_header.loadLibrary,
    ),
    'gplx_policy': ClientLoader(
      (p) => _gplx_policy.GPLXPolicy(),
      loader: _gplx_policy.loadLibrary,
    ),
  },
);
