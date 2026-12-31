// taskflow_theme.dart
//
// Taskflow design tokens -> Flutter ThemeData / ColorScheme / TextTheme.
//
// Setup
//   pubspec.yaml:  google_fonts: ^6.2.1
//   Flutter >= 3.27 (uses CardThemeData / DialogThemeData / WidgetState*).
//   If the analyzer asks for it on a newer SDK, swap InputDecorationTheme for
//   InputDecorationThemeData.
//
// Usage
//   MaterialApp(
//     theme: TaskflowTheme.light,
//     darkTheme: TaskflowTheme.dark,
//     themeMode: ThemeMode.dark, // drive from the Settings > Appearance toggle
//   );
//
//   // Priority / tag colors (no ColorScheme slot for these, so they live in a
//   // ThemeExtension):
//   final tf = context.tf;
//   Container(
//     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//     decoration: BoxDecoration(
//       color: TaskflowColors.tint(tf.priorityHigh),
//       borderRadius: BorderRadius.circular(6),
//     ),
//     child: Text('High',
//         style: Theme.of(context)
//             .textTheme
//             .labelSmall
//             ?.copyWith(color: tf.priorityHigh)),
//   );
//
// Type scale -> where it is used in the design
//   headlineLarge   28/800  "Taskflow" header on the mobile list
//   headlineMedium  22/800  screen titles, mobile task-detail title
//   headlineSmall   19/800  desktop detail-panel title
//   titleLarge      17/700  app bar titles, dialog titles
//   titleMedium     16/600  task title in a mobile card
//   titleSmall      14/600  settings row labels, desktop row titles, nav items
//   bodyLarge       15/400  task description on the detail screen
//   bodyMedium      14/400  inputs, general body
//   bodySmall       13/400  muted description preview (single line)
//   labelLarge      15/700  buttons
//   labelMedium     12/700  section headers (apply .toUpperCase() at call site)
//   labelSmall      11/700  priority badges
//
// The design is dark-only. The LIGHT palette below is an extrapolation using
// the same structure so the Light/Dark/System setting has something to switch
// to. Treat those values as a starting point, not as approved design.

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Corner radii used across the design.
abstract final class TaskflowRadii {
  static const double badge = 6;
  static const double chip = 10;
  static const double input = 12;
  static const double button = 14;
  static const double card = 16;
  static const double dialog = 18;
  static const double fab = 18;
}

/// Colors that have no home in [ColorScheme].
@immutable
class TaskflowColors extends ThemeExtension<TaskflowColors> {
  const TaskflowColors({
    required this.priorityHigh,
    required this.priorityMedium,
    required this.priorityLow,
    required this.tagWork,
    required this.tagPersonal,
    required this.tagHome,
    required this.tagSchool,
    required this.tagErrands,
    required this.textMuted,
    required this.success,
  });

  final Color priorityHigh;
  final Color priorityMedium;
  final Color priorityLow;
  final Color tagWork;
  final Color tagPersonal;
  final Color tagHome;
  final Color tagSchool;
  final Color tagErrands;

  /// Tertiary text: placeholders, description previews, section headers.
  final Color textMuted;

  /// "Connected" status dot/text in AI settings.
  final Color success;

  static const dark = TaskflowColors(
    priorityHigh: Color(0xFFFF5470),
    priorityMedium: Color(0xFFFFB020),
    priorityLow: Color(0xFF2DD4BF),
    tagWork: Color(0xFF60A5FA),
    tagPersonal: Color(0xFFF472B6),
    tagSchool: Color.fromARGB(255, 88, 106, 226),
    tagHome: Color(0xFF34D399),
    tagErrands: Color(0xFFA78BFA),
    textMuted: Color(0xFF6E6E82),
    success: Color(0xFF2DD4BF),
  );

  // Extrapolated (darker so text on white stays legible).
  static const light = TaskflowColors(
    priorityHigh: Color(0xFFE0334F),
    priorityMedium: Color(0xFFB26A00),
    priorityLow: Color(0xFF0E9F8E),
    tagWork: Color(0xFF2563EB),
    tagPersonal: Color(0xFFDB2777),
    tagHome: Color(0xFF059669),
    tagSchool: Color.fromARGB(255, 88, 106, 226),
    tagErrands: Color(0xFF7C3AED),
    textMuted: Color(0xFF8A8AA0),
    success: Color(0xFF0E9F8E),
  );

  /// Translucent background for badges and selected chips (design uses ~16%).
  static Color tint(Color color, [double opacity = 0.16]) =>
      color.withAlpha((opacity * 255).round());

  @override
  TaskflowColors copyWith({
    Color? priorityHigh,
    Color? priorityMedium,
    Color? priorityLow,
    Color? tagWork,
    Color? tagPersonal,
    Color? tagHome,
    Color? tagErrands,
    Color? tagSchool,
    Color? textMuted,
    Color? success,
  }) {
    return TaskflowColors(
      priorityHigh: priorityHigh ?? this.priorityHigh,
      priorityMedium: priorityMedium ?? this.priorityMedium,
      priorityLow: priorityLow ?? this.priorityLow,
      tagWork: tagWork ?? this.tagWork,
      tagPersonal: tagPersonal ?? this.tagPersonal,
      tagHome: tagHome ?? this.tagHome,
      tagErrands: tagErrands ?? this.tagErrands,
      textMuted: textMuted ?? this.textMuted,
      tagSchool: tagSchool ?? this.tagSchool,
      success: success ?? this.success,
    );
  }

  @override
  TaskflowColors lerp(ThemeExtension<TaskflowColors>? other, double t) {
    if (other is! TaskflowColors) return this;
    return TaskflowColors(
      priorityHigh: Color.lerp(priorityHigh, other.priorityHigh, t)!,
      priorityMedium: Color.lerp(priorityMedium, other.priorityMedium, t)!,
      priorityLow: Color.lerp(priorityLow, other.priorityLow, t)!,
      tagWork: Color.lerp(tagWork, other.tagWork, t)!,
      tagPersonal: Color.lerp(tagPersonal, other.tagPersonal, t)!,
      tagHome: Color.lerp(tagHome, other.tagHome, t)!,
      tagSchool: Color.lerp(tagSchool, other.tagSchool, t)!,
      tagErrands: Color.lerp(tagErrands, other.tagErrands, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      success: Color.lerp(success, other.success, t)!,
    );
  }
}

extension TaskflowThemeContext on BuildContext {
  TaskflowColors get tf => Theme.of(this).extension<TaskflowColors>()!;
}

// ---------------------------------------------------------------------------
// ColorScheme
// ---------------------------------------------------------------------------

const Color _accent = Color(0xFF7C5CFF);

const ColorScheme _darkScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: _accent,
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFF251F42),
  onPrimaryContainer: Color(0xFFC9BDFF),
  secondary: Color(0xFF9B82FF),
  onSecondary: Color(0xFF121218),
  secondaryContainer: Color(0xFF22222E),
  onSecondaryContainer: Color(0xFFF5F5F7),
  tertiary: Color(0xFF2DD4BF),
  onTertiary: Color(0xFF121218),
  tertiaryContainer: Color(0xFF163133),
  onTertiaryContainer: Color(0xFF7CF0DF),
  error: Color(0xFFFF5470),
  onError: Color(0xFF121218),
  errorContainer: Color(0xFF381D26),
  onErrorContainer: Color(0xFFFF8FA3),
  surface: Color(0xFF121218), // app background
  onSurface: Color(0xFFF5F5F7),
  onSurfaceVariant: Color(0xFF9A9AAE),
  surfaceDim: Color(0xFF0B0B10),
  surfaceBright: Color(0xFF2C2C3A),
  surfaceContainerLowest: Color(0xFF0B0B10),
  surfaceContainerLow: Color(0xFF16161D),
  surfaceContainer: Color(0xFF1B1B24), // cards, grouped rows
  surfaceContainerHigh: Color(0xFF22222E), // inputs, menus
  surfaceContainerHighest: Color(0xFF2C2C3A),
  outline: Color(0xFF3A3A48), // checkbox ring
  outlineVariant: Color(0xFF2C2C3A), // hairlines, card borders
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFFF5F5F7),
  onInverseSurface: Color(0xFF121218),
  inversePrimary: Color(0xFF5A3DD6),
  surfaceTint: Colors.transparent,
);

// Extrapolated, see header note.
const ColorScheme _lightScheme = ColorScheme(
  brightness: Brightness.light,
  primary: _accent,
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFFE9E3FF),
  onPrimaryContainer: Color(0xFF2A1C6B),
  secondary: Color(0xFF5F44D6),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFEEEEF3),
  onSecondaryContainer: Color(0xFF16161C),
  tertiary: Color(0xFF0E9F8E),
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFD5F5F0),
  onTertiaryContainer: Color(0xFF07524A),
  error: Color(0xFFE0334F),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFFFE1E6),
  onErrorContainer: Color(0xFF7A1226),
  surface: Color(0xFFF4F4F8),
  onSurface: Color(0xFF16161C),
  onSurfaceVariant: Color(0xFF5F5F73),
  surfaceDim: Color(0xFFE4E4EB),
  surfaceBright: Color(0xFFFFFFFF),
  surfaceContainerLowest: Color(0xFFFFFFFF),
  surfaceContainerLow: Color(0xFFFAFAFC),
  surfaceContainer: Color(0xFFFFFFFF),
  surfaceContainerHigh: Color(0xFFEEEEF3),
  surfaceContainerHighest: Color(0xFFE4E4EB),
  outline: Color(0xFFCFCFDA),
  outlineVariant: Color(0xFFE2E2EA),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFF1B1B24),
  onInverseSurface: Color(0xFFF5F5F7),
  inversePrimary: Color(0xFFB7A6FF),
  surfaceTint: Colors.transparent,
);

// ---------------------------------------------------------------------------
// TextTheme (Manrope). letterSpacing is in logical px: design em * font size.
// ---------------------------------------------------------------------------

TextTheme _textTheme(ColorScheme s, TaskflowColors c) {
  TextStyle m(
    double size,
    FontWeight weight, {
    Color? color,
    double? height,
    double? spacing,
  }) => GoogleFonts.manrope(
    fontSize: size,
    fontWeight: weight,
    color: color ?? s.onSurface,
    height: height,
    letterSpacing: spacing,
  );

  // Long-form body copy sits between primary and secondary text.
  final softBody = Color.lerp(s.onSurface, s.onSurfaceVariant, 0.5)!;

  return TextTheme(
    // Not used in the current design; scaled to stay on-brand.
    displayLarge: m(44, FontWeight.w800, spacing: -0.88),
    displayMedium: m(36, FontWeight.w800, spacing: -0.72),
    displaySmall: m(30, FontWeight.w800, spacing: -0.6),

    headlineLarge: m(28, FontWeight.w800, spacing: -0.56),
    headlineMedium: m(22, FontWeight.w800, spacing: -0.22, height: 1.3),
    headlineSmall: m(19, FontWeight.w800, spacing: -0.19, height: 1.3),

    titleLarge: m(17, FontWeight.w700),
    titleMedium: m(16, FontWeight.w600),
    titleSmall: m(14, FontWeight.w600),

    bodyLarge: m(15, FontWeight.w400, color: softBody, height: 1.6),
    bodyMedium: m(14, FontWeight.w400, height: 1.5),
    bodySmall: m(13, FontWeight.w400, color: c.textMuted, height: 1.4),

    labelLarge: m(15, FontWeight.w700),
    labelMedium: m(12, FontWeight.w700, color: c.textMuted, spacing: 0.48),
    labelSmall: m(11, FontWeight.w700, color: s.onSurfaceVariant),
  );
}

// ---------------------------------------------------------------------------
// ThemeData
// ---------------------------------------------------------------------------

abstract final class TaskflowTheme {
  // Getters (not static finals) so hot reload picks up edits and so
  // GoogleFonts is only touched once the widget tree is building.
  static ThemeData get dark => _build(_darkScheme, TaskflowColors.dark);
  static ThemeData get light => _build(_lightScheme, TaskflowColors.light);

  static ThemeData _build(ColorScheme s, TaskflowColors c) {
    final text = _textTheme(s, c);
    final hairline = BorderSide(color: s.outlineVariant);

    RoundedRectangleBorder rounded(double radius, {bool bordered = false}) =>
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: bordered ? hairline : BorderSide.none,
        );

    OutlineInputBorder inputBorder(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(TaskflowRadii.input),
      borderSide: BorderSide(color: color),
    );

    bool isSelected(Set<WidgetState> states) =>
        states.contains(WidgetState.selected);

    final chipLabel = text.labelLarge?.copyWith(
      fontSize: 13,
      fontWeight: FontWeight.w600,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: s,
      textTheme: text,
      extensions: <ThemeExtension<dynamic>>[c],
      scaffoldBackgroundColor: s.surface,
      canvasColor: s.surface,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      splashColor: s.primary.withAlpha(0x1A),
      highlightColor: Colors.transparent,
      hoverColor: s.onSurface.withAlpha(0x0A),
      iconTheme: IconThemeData(color: s.onSurfaceVariant, size: 20),

      appBarTheme: AppBarTheme(
        backgroundColor: s.surface,
        foregroundColor: s.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: text.titleLarge,
        iconTheme: IconThemeData(color: s.onSurface, size: 20),
        actionsIconTheme: IconThemeData(color: s.onSurfaceVariant, size: 20),
      ),

      cardTheme: CardThemeData(
        color: s.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: rounded(TaskflowRadii.card, bordered: true),
      ),

      dividerTheme: DividerThemeData(
        color: s.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      // Default is the filled "description" box. For the underline-only task
      // name field, override at the call site with UnderlineInputBorder and
      // filled: false.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: s.surfaceContainer,
        contentPadding: const EdgeInsets.all(14),
        hintStyle: text.bodyMedium?.copyWith(color: c.textMuted),
        labelStyle: text.bodyMedium?.copyWith(color: s.onSurfaceVariant),
        prefixIconColor: s.onSurfaceVariant,
        suffixIconColor: s.onSurfaceVariant,
        border: inputBorder(s.outlineVariant),
        enabledBorder: inputBorder(s.outlineVariant),
        disabledBorder: inputBorder(s.outlineVariant),
        focusedBorder: inputBorder(s.primary),
        errorBorder: inputBorder(s.error),
        focusedErrorBorder: inputBorder(s.error),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: s.primary,
          foregroundColor: s.onPrimary,
          disabledBackgroundColor: s.surfaceContainerHighest,
          disabledForegroundColor: c.textMuted,
          elevation: 0,
          minimumSize: const Size(64, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: rounded(TaskflowRadii.button),
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: s.onSurfaceVariant,
          side: hairline,
          minimumSize: const Size(64, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: rounded(TaskflowRadii.button),
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: s.primary,
          shape: rounded(TaskflowRadii.chip, bordered: true),
          textStyle: text.labelLarge?.copyWith(fontSize: 14),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: s.onSurfaceVariant,
          shape: rounded(TaskflowRadii.input),
        ),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: s.primary,
        foregroundColor: s.onPrimary,
        elevation: 6,
        highlightElevation: 8,
        shape: rounded(TaskflowRadii.fab),
      ),

      // Works for FilterChip (tags) and ChoiceChip. Per-tag colored borders in
      // the design are set at the call site with the TaskflowColors tag colors.
      chipTheme: ChipThemeData(
        backgroundColor: Colors.transparent,
        selectedColor: s.primary.withAlpha(0x1A),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        pressElevation: 0,
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        shape: rounded(TaskflowRadii.chip),
        side: WidgetStateBorderSide.resolveWith(
          (states) =>
              isSelected(states) ? BorderSide(color: s.primary) : hairline,
        ),
        labelStyle: chipLabel?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => isSelected(states) ? s.primary : s.onSurfaceVariant,
          ),
        ),
      ),

      // Priority (Low/Medium/High) and Appearance (Light/Dark/System).
      // Pass showSelectedIcon: false on the widget to drop the check icon.
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(rounded(TaskflowRadii.chip)),
          side: WidgetStateBorderSide.resolveWith(
            (states) =>
                isSelected(states) ? BorderSide(color: s.primary) : hairline,
          ),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => isSelected(states)
                ? s.primary.withAlpha(0x1A)
                : Colors.transparent,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => isSelected(states) ? s.primary : s.onSurfaceVariant,
          ),
          textStyle: WidgetStatePropertyAll(chipLabel),
        ),
      ),

      // Repeat / notifications / AI toggles: white knob, accent track.
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => isSelected(states) ? s.primary : s.outlineVariant,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),

      // Round task checkbox with a 2px ring.
      checkboxTheme: CheckboxThemeData(
        shape: const CircleBorder(),
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(
            width: 2,
            color: isSelected(states) ? s.primary : s.outline,
          ),
        ),
        fillColor: WidgetStateProperty.resolveWith(
          (states) => isSelected(states) ? s.primary : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(s.surface),
      ),

      listTileTheme: ListTileThemeData(
        iconColor: s.onSurfaceVariant,
        textColor: s.onSurface,
        selectedColor: s.primary,
        selectedTileColor: s.primary.withAlpha(0x1A),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        titleTextStyle: text.titleSmall,
        subtitleTextStyle: text.bodySmall?.copyWith(
          fontSize: 12,
          color: c.textMuted,
        ),
        shape: rounded(TaskflowRadii.chip),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: s.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 24,
        shadowColor: s.shadow,
        shape: rounded(TaskflowRadii.dialog, bordered: true),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: s.surfaceContainer,
        modalBackgroundColor: s.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: s.outline,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: s.surfaceContainerHigh,
        contentTextStyle: text.bodyMedium,
        actionTextColor: s.primary,
        shape: rounded(TaskflowRadii.input, bordered: true),
      ),

      // Sort menu.
      popupMenuTheme: PopupMenuThemeData(
        color: s.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        textStyle: text.titleSmall,
        shape: rounded(TaskflowRadii.input, bordered: true),
      ),

      // Desktop sidebar, if you build it with NavigationRail.
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: s.surface,
        indicatorColor: s.primary.withAlpha(0x1A),
        selectedIconTheme: IconThemeData(color: s.primary),
        unselectedIconTheme: IconThemeData(color: s.onSurfaceVariant),
        selectedLabelTextStyle: text.titleSmall?.copyWith(color: s.primary),
        unselectedLabelTextStyle: text.titleSmall?.copyWith(
          color: s.onSurfaceVariant,
        ),
      ),

      // Desktop extras.
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: s.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: text.labelMedium?.copyWith(
          color: s.onSurface,
          letterSpacing: 0,
        ),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(s.outlineVariant),
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll(8),
      ),

      textSelectionTheme: TextSelectionThemeData(
        cursorColor: s.primary,
        selectionColor: s.primary.withAlpha(0x4D),
        selectionHandleColor: s.primary,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: s.primary,
        linearTrackColor: s.surfaceContainerHighest,
      ),
    );
  }
}
