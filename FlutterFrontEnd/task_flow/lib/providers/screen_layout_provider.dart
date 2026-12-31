import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Logical-pixel width above which the desktop layout is used.
const double largeScreenMinWidth = 860;

enum ScreenLayout { mobile, desktop }

final screenLayoutProvider =
    NotifierProvider<ScreenLayoutNotifier, ScreenLayout>(
      ScreenLayoutNotifier.new,
    );

/// Tracks the *window* size (not the size of whatever widget is asking) and
/// exposes whether the app should use the mobile or desktop layout.
///
/// Listens to window metric changes, so resizing the window updates the
/// state. Riverpod only notifies listeners when the value actually changes
/// (mobile <-> desktop), so resizing within one layout causes no rebuilds.
class ScreenLayoutNotifier extends Notifier<ScreenLayout> {
  @override
  ScreenLayout build() {
    final observer = _WindowMetricsObserver(() => state = _currentLayout());
    WidgetsBinding.instance.addObserver(observer);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(observer));
    return _currentLayout();
  }

  ScreenLayout _currentLayout() {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final width = view.physicalSize.width / view.devicePixelRatio;
    return width > largeScreenMinWidth
        ? ScreenLayout.desktop
        : ScreenLayout.mobile;
  }
}

class _WindowMetricsObserver with WidgetsBindingObserver {
  _WindowMetricsObserver(this.onChange);
  final VoidCallback onChange;

  @override
  void didChangeMetrics() => onChange();
}
