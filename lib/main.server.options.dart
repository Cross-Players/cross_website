// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:cross_website/components/common/menu_button.dart'
    as _menu_button;
import 'package:cross_website/components/home_page/footer_block.dart'
    as _footer_block;
import 'package:cross_website/components/header.dart' as _header;
import 'package:cross_website/constants/app_colors.dart' as _app_colors;
import 'package:cross_website/constants/theme_toogle.dart' as _theme_toogle;
import 'package:cross_website/pages/policy/gplx_policy.dart' as _gplx_policy;
import 'package:cross_website/pages/career_view.dart' as _career_view;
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
  clients: {_app.App: ClientTarget<_app.App>('app', params: __appApp)},
  styles: () => [
    ..._app_colors.root,
    ..._app.AppState.styles,
    ..._header.HeaderState.styles,
    ..._menu_button.MenuButton.styles,
    ..._footer_block.FooterBlock.style,
    ..._theme_toogle.ThemeToggleState.styles,
    ..._career_view.CareerView.styles,
    ..._gplx_policy.GPLXPolicy.styles,
  ],
);

Map<String, Object?> __appApp(_app.App c) => {
  'careerJobs': c.careerJobs,
  'careersErrorMessage': c.careersErrorMessage,
};
