import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Minimum touch target (spec 04 §2: gym-proof, ≥ 56 dp).
const double kTarget = 56;

/// Corner radius of buttons, chips and cards: rectangular with soft corners
/// rather than pills (owner, 18 Nov).
const double kRadius = 10;

/// Spacing scale. Side margin of every screen; heading → its control;
/// control → its helper text; between sections.
const double kPage = 20;
const double kGapS = 8;
const double kGapM = 12;
const double kGapL = 28;

/// Charts (Body, Insights): plot height, trend line width, data dot radius.
const double kChartHeight = 180;
const double kChartLine = 2;
const double kChartDot = 2.5;

/// Progress photos: ghost overlay opacity and thumbnail size.
const double kGhostOpacity = 0.35;
const double kThumb = 96;

final _shape = RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(kRadius),
);

/// Padding for a scrolling screen, including the system navigation bar
/// (the app draws edge to edge, so the last item must clear it).
EdgeInsets screenPadding(BuildContext context) => EdgeInsets.fromLTRB(
  kPage,
  16,
  kPage,
  24 + MediaQuery.paddingOf(context).bottom,
);

/// The look (decision #46, owner 24 Nov): inspired by the Nothing phone's
/// monochrome design. Black, tiles one step lighter with a hairline, white
/// text, grey for secondary text, and red only where something needs the
/// user (plus one decorative dot under the active tab).
const kBlack = Color(0xFF000000);
const kTile = Color(0xFF141414);
const kLine = Color(0xFF262626);

/// Outline of buttons, chips and steppers.
const kLineStrong = Color(0xFF333333);

/// Secondary text: 5.6 : 1 on a tile, 6.1 : 1 on black.
const kGrey = Color(0xFF8A8A8E);

/// Not-yet states (a planned day, an empty value).
const kDim = Color(0xFF555555);

/// An empty dot in a dot row or ring.
const kDotOff = Color(0xFF2E2E2E);

/// A partly done dot (protein "partly", earlier days in a chart).
const kDotPart = Color(0xFF6E6E6E);
const kWhite = Color(0xFFFFFFFF);

/// Alerts: a missed session, the typo check, rest past 3:00, a sync gap.
/// For dots and marks; red text uses the scheme's lighter error colour.
const kRed = Color(0xFFD71921);

/// Corner radius of tiles (cards); buttons and chips keep [kRadius].
const double kTileRadius = 24;

/// Kept for screens that still refer to the old brand grey.
const kBrandGrey = kGrey;

const kFontBody = 'Inter';
const kFontMono = 'SpaceMono';
const kFontNumber = 'Doto';

/// Big numbers in dot digits (kg, reps, timer, weight). Readable from
/// 28 px up only; smaller numbers use the body font.
TextStyle numberStyle(double size, {Color color = kWhite}) => TextStyle(
  fontFamily: kFontNumber,
  fontWeight: FontWeight.w800,
  fontSize: size,
  height: 1,
  color: color,
);

/// Small uppercase label above a value ("WEIGHT · KG"). Pass upper-case
/// text.
const kLabelStyle = TextStyle(
  fontFamily: kFontMono,
  fontSize: 11,
  letterSpacing: 0.9,
  height: 1.3,
  color: kGrey,
);

const _white = kWhite;
const _black = kBlack;

const _darkScheme = ColorScheme(
  brightness: Brightness.dark,
  // Primary actions are white with black text (Start, Done, selected chips).
  primary: _white,
  onPrimary: _black,
  primaryContainer: Color(0xFF2A2A2A),
  onPrimaryContainer: _white,
  secondary: kGrey,
  onSecondary: _black,
  secondaryContainer: kTile,
  onSecondaryContainer: _white,
  tertiary: Color(0xFFBDBDBD),
  onTertiary: _black,
  tertiaryContainer: Color(0xFF2A2A2A),
  onTertiaryContainer: _white,
  // Red text must stay readable: a lighter red than the kRed marks.
  error: Color(0xFFFF5A4F),
  onError: _black,
  errorContainer: Color(0xFF4A0F0C),
  onErrorContainer: _white,
  surface: _black,
  onSurface: _white,
  onSurfaceVariant: kGrey,
  surfaceDim: _black,
  surfaceBright: Color(0xFF2A2A2A),
  surfaceContainerLowest: _black,
  surfaceContainerLow: kTile,
  surfaceContainer: kTile,
  surfaceContainerHigh: Color(0xFF1A1A1A),
  surfaceContainerHighest: Color(0xFF222222),
  outline: kLineStrong,
  outlineVariant: kLine,
  shadow: _black,
  scrim: _black,
  inverseSurface: _white,
  onInverseSurface: _black,
  inversePrimary: Color(0xFF424242),
  surfaceTint: Color(0x00000000),
);

/// Text roles: Inter for headings (light) and body, Space Mono for labels
/// and buttons.
TextTheme _textTheme(TextTheme t) {
  TextStyle mono(TextStyle? s, double size) =>
      (s ?? const TextStyle()).copyWith(
        fontFamily: kFontMono,
        fontSize: size,
        letterSpacing: size * 0.08,
        fontWeight: FontWeight.w400,
      );
  TextStyle light(TextStyle? s) => (s ?? const TextStyle()).copyWith(
    fontFamily: kFontBody,
    fontWeight: FontWeight.w300,
    letterSpacing: -0.4,
  );
  return t
      .apply(fontFamily: kFontBody)
      .copyWith(
        displayLarge: light(t.displayLarge),
        displayMedium: light(t.displayMedium),
        displaySmall: light(t.displaySmall),
        headlineLarge: light(t.headlineLarge),
        headlineMedium: light(t.headlineMedium),
        headlineSmall: light(t.headlineSmall),
        labelLarge: mono(t.labelLarge, 13),
        labelMedium: mono(t.labelMedium, 11),
        labelSmall: mono(t.labelSmall, 10),
      );
}

ThemeData gymTheme(Brightness brightness) {
  final scheme = brightness == Brightness.dark
      ? _darkScheme
      : ColorScheme.fromSeed(seedColor: kGrey, brightness: brightness);
  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    fontFamily: kFontBody,
  );
  final text = _textTheme(base.textTheme);
  const buttonPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 12);
  const outline = BorderSide(color: kLineStrong);
  final tileShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(kTileRadius),
    side: const BorderSide(color: kLine),
  );
  return base.copyWith(
    textTheme: text,
    // Transparent system bars without Android's light contrast scrim, so the
    // navigation bar matches the dark app (seen on the A55, 18 Nov). AppBars
    // apply this style to both system bars.
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      titleTextStyle: text.headlineMedium?.copyWith(color: scheme.onSurface),
      systemOverlayStyle:
          (brightness == Brightness.dark
                  ? SystemUiOverlayStyle.light
                  : SystemUiOverlayStyle.dark)
              .copyWith(
                statusBarColor: Colors.transparent,
                systemNavigationBarColor: Colors.transparent,
                systemNavigationBarDividerColor: Colors.transparent,
                systemNavigationBarContrastEnforced: false,
                systemStatusBarContrastEnforced: false,
              ),
    ),
    scaffoldBackgroundColor: scheme.surface,
    // iOS-style motion: pages slide in with parallax and can be swiped back
    // from the left edge; no ink ripples, only the pressed highlight.
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
    splashFactory: NoSplash.splashFactory,
    visualDensity: VisualDensity.standard,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    dividerTheme: const DividerThemeData(color: kLine, space: 1),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(kTarget, kTarget),
        padding: buttonPadding,
        shape: _shape,
        textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        disabledBackgroundColor: const Color(0xFF1A1A1A),
        disabledForegroundColor: kDim,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(kTarget, kTarget),
        padding: buttonPadding,
        shape: _shape,
        side: outline,
        foregroundColor: scheme.onSurface,
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: buttonPadding,
        shape: _shape,
        foregroundColor: scheme.onSurface,
        textStyle: text.labelLarge,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(kTarget, kTarget),
        padding: buttonPadding,
        shape: _shape,
        elevation: 0,
        textStyle: text.labelLarge,
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(shape: _shape),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        minimumSize: const Size(kTarget, kTarget),
        shape: _shape,
        side: outline,
        selectedBackgroundColor: scheme.primary,
        selectedForegroundColor: scheme.onPrimary,
        foregroundColor: scheme.onSurface,
        textStyle: text.labelLarge,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    // Cards are the tiles of the design: flat, one step above black, with a
    // hairline.
    cardTheme: base.cardTheme.copyWith(
      color: kTile,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      shape: tileShape,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: kTile,
      surfaceTintColor: Colors.transparent,
      dragHandleColor: kDim,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(kTileRadius)),
      ),
    ),
    dialogTheme: base.dialogTheme.copyWith(
      backgroundColor: kTile,
      surfaceTintColor: Colors.transparent,
      shape: tileShape,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: kWhite,
      contentTextStyle: text.bodyMedium?.copyWith(color: kBlack),
      actionTextColor: kBlack,
      behavior: SnackBarBehavior.floating,
      shape: _shape,
    ),
    navigationBarTheme: base.navigationBarTheme.copyWith(
      indicatorShape: _shape,
    ),
    // Chips: mono, smaller and tighter than buttons so a row of four fits.
    chipTheme: base.chipTheme.copyWith(
      // Black on a selected (white) chip, white otherwise: a FilterChip
      // took the plain colour for both and its label vanished (owner,
      // 24 Nov: supplements in the evening check-in).
      labelStyle: text.labelLarge?.copyWith(
        color: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.disabled)
              ? kDim
              : s.contains(WidgetState.selected)
              ? kBlack
              : kWhite,
        ),
        fontSize: 12,
        letterSpacing: 0.3,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      shape: _shape,
      side: outline,
      backgroundColor: kBlack,
      selectedColor: scheme.primary,
      checkmarkColor: scheme.onPrimary,
      secondaryLabelStyle: text.labelLarge?.copyWith(
        color: scheme.onPrimary,
        fontSize: 12,
        letterSpacing: 0.3,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? kBlack : kGrey,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? kWhite : kBlack,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(kLineStrong),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: kWhite),
    listTileTheme: const ListTileThemeData(iconColor: kWhite),
    inputDecorationTheme: base.inputDecorationTheme.copyWith(
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(kRadius)),
        borderSide: outline,
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(kRadius)),
        borderSide: outline,
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(kRadius)),
        borderSide: BorderSide(color: kWhite),
      ),
    ),
  );
}
