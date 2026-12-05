# Agricultural Expert

Offline-first plant disease diagnosis in Arabic and English. This repository is at Phase 1 of 10.

## Phase 1 scope

- Feature-first Clean Architecture folders, with the remaining layers added in later phases.
- Design system: palette, spacing and radius scales, type scale, and light and dark themes.
- Adaptive navigation: bottom bar under 600 px, labelled rail from 600 px, extended rail from 1100 px.
- Five destinations: Home, Diagnose, Plant library, History, Assistant.
- Settings with language and theme choices. Both persist across restarts.
- Arabic and English strings in ARB files, generated with `gen-l10n`. Arabic renders RTL.
- Empty states for the four sections that are not built yet. They contain no controls that do nothing.

Phase 2 adds SQLite, migrations and seed data.

## Setup

Requires Flutter 3.27 or later.

1. Add the platform runners to this folder:
   `flutter create --project-name agricultural_expert --platforms=android,ios,web .`
   Existing files in `lib/` and `pubspec.yaml` are kept.
2. Install packages: `flutter pub get`. The localization code regenerates automatically.
3. Run: `flutter run`.
4. Check: `flutter analyze` and `flutter test`.

## Fonts

The theme names Manrope (Latin) and IBM Plex Sans Arabic (Arabic). Both are licensed under the SIL Open Font License.

1. Download the files from Google Fonts and place them in `assets/fonts/`:
   - `Manrope-Regular.ttf`, `Manrope-SemiBold.ttf`, `Manrope-Bold.ttf`
   - `IBMPlexSansArabic-Regular.ttf`, `IBMPlexSansArabic-SemiBold.ttf`, `IBMPlexSansArabic-Bold.ttf`
2. Uncomment the `fonts:` block at the bottom of `pubspec.yaml`.

Until then the app uses the platform font. Bundling the fonts keeps offline rendering identical across devices.

## Design decisions

- Palette follows the brief. The brief's secondary text colour (#718078) measures 3.9:1 on the light background, below the 4.5:1 needed for body text. The token is darkened to #5F6D65 (5.1:1). Revert in `app_colors.dart` if you prefer the original value.
- Accent gold is never used for text. On light surfaces it is too low in contrast.
- One decorative element, the leaf-vein motif on the home hero. Nothing else is decorative.
- Corner radii are tiered: 8 for chips, 12 for controls, 16 for content surfaces, 24 for the hero.
- Letter-spacing is applied to Latin text only.

## Not yet verified

This code was written without a Flutter SDK available, so it has not been compiled, analyzed or tested. Run `flutter analyze` and `flutter test` first and fix anything they report.

## Folder layout

```
lib/
  core/
    layout/        breakpoints
    preferences/   theme and language persistence
    routing/       route paths, destinations, GoRouter
    theme/         colours, metrics, type scale, ThemeData
    widgets/       shell, empty state, leaf-vein painter
  features/
    home/ diagnosis/ library/ history/ assistant/ settings/
      presentation/
  l10n/            ARB sources; generated/ holds the output
test/
```
