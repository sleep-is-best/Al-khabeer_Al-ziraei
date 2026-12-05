/// Spacing scale. Every gap in the app uses one of these values.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Corner radii, tiered by hierarchy. Controls stay tight, content surfaces
/// are medium, and the single hero surface on a screen is the largest.
abstract final class AppRadius {
  static const double chip = 8;
  static const double control = 12;
  static const double card = 16;
  static const double hero = 24;
}
