// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:cross_website/components/site/site_cookie_banner.dart'
    as _site_cookie_banner;
import 'package:cross_website/components/site/site_header.dart' as _site_header;
import 'package:cross_website/constants/app_colors.dart' as _app_colors;
import 'package:cross_website/constants/theme_toogle.dart' as _theme_toogle;
import 'package:cross_website/pages/policy/gplx_policy.dart' as _gplx_policy;
import 'package:cross_website/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _site_cookie_banner.SiteCookieBanner:
        ClientTarget<_site_cookie_banner.SiteCookieBanner>(
          'site_cookie_banner',
          params: __site_cookie_bannerSiteCookieBanner,
        ),
    _site_header.SiteHeader: ClientTarget<_site_header.SiteHeader>(
      'site_header',
      params: __site_headerSiteHeader,
    ),
    _gplx_policy.GPLXPolicy: ClientTarget<_gplx_policy.GPLXPolicy>(
      'gplx_policy',
    ),
  },
  styles: () => [
    ..._app_colors.root,
    ..._app.App.styles,
    ..._theme_toogle.ThemeToggleState.styles,
    ..._gplx_policy.GPLXPolicy.styles,
  ],
);

Map<String, Object?> __site_cookie_bannerSiteCookieBanner(
  _site_cookie_banner.SiteCookieBanner c,
) => {'lang': c.lang};
Map<String, Object?> __site_headerSiteHeader(_site_header.SiteHeader c) => {
  'lang': c.lang,
  'path': c.path,
};
