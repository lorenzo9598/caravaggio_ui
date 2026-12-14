# Changelog

All notable changes to this project will be documented in this file.  

## [Unreleased]

## [1.2.3] - 2026-12-14

### Changed
- Removed unused `device_preview` dependency from the published package (it remains in the example app only).
- Applied `dart format` and fixed `require_trailing_commas` lints for a clean pub.dev static analysis score.

## [1.2.2] - 2026-12-14

### Fixed
- **CScaffold**: background gradient and `backgroundLayers` fill the viewport even when body content is shorter than the screen (body stack wrapped in `Positioned.fill`).

## [1.2.1] - 2026-12-14

### Changed
- **CBottomNavigationBar**: optional `backgroundColor`, `borderColor`, and `shadowColor` (primary-tinted defaults unchanged when omitted). Default capsule and selected-chip radii use [AppRadius.m].

## [1.2.0] - 2026-12-04

### Added
- **CBottomNavigationBar** / **CBottomNavigationBarItem**: floating pill bottom navigation for the app shell (2–5 destinations). Light primary-tinted capsule + selected primary chip (same tokens as **CTabs**). Optional `radius` / `itemRadius` ([AppRadius], same pattern as **CButton**). Labels via **CText.label**. **CScaffold** overlays `bottomBar` on the body stack (not `Scaffold.bottomNavigationBar`) so the page gradient shows behind the pill with no opaque strip. Pass it to **CScaffold** `bottomBar` (the example `CustomScaffold` forwards the same parameter). The unpublished name CBottomBar was renamed before publish.

### Changed
- **Fields**: one surface instead of a disabled field stacked under the real input. Text, cursor, and padding follow the field style, and a single-line field keeps a comfortable touch height.
- **CDropdown**: validation message is visible (it was collapsed with `height: 0`).

## [1.1.1] - 2026-11-03

### Added
- **CModalBottomSheet** / **showCModalBottomSheet**: optional [CPopupStyle] for the same header and surface overrides as [CPopup] (`headerColor`, `backgroundColor`, `titleTextStyle`, `subtitleTextStyle`, `iconColor`, `iconBackgroundColor`).

### Changed
- **CPopupStyle** docs: shared by [CPopup] and [CModalBottomSheet].

## [1.1.0] - 2026-08-28

### Added
- **AppSpacing**: new layout constants `md` (8.0), `lg` (12.0), `xl` (16.0), and `xxl` (20.0).
- **CPopupStyle**: optional colors and text styles for [CPopup] and [CPopupHeader] (`headerColor`, `backgroundColor`, `titleTextStyle`, `subtitleTextStyle`, `iconColor`, `iconBackgroundColor`).
- **CPopupAction.textStyle**: optional override for action button labels.
- **CPopupHeader**: direct style overrides for background, title, subtitle, and icon badge colors.

### Changed
- **[CDropdown]**: uses `initialValue` instead of deprecated `value` on `DropdownButtonFormField`.
- **[CRadioGroup]**: refactored to use Flutter's `RadioGroup` widget, simplifying state management.

### Fixed
- Resolved analyzer warnings in [CDropdown] and [CRadioGroup].

## [1.0.7]

### Added
- **FieldLabelType** on [CFieldDecoration]: choose label placement for [CTextField], [CAutocomplete], and [CDropdown].
  - `FieldLabelType.above` (default) — label rendered above the field (previous behavior).
  - `FieldLabelType.inline` — Material floating label via `InputDecoration.labelText`.
- With `inline` + `required`, an asterisk is appended to `labelText` (`Label *`).

### Notes
- `FieldLabelType.inline` requires `labelText` (not a `label` widget) and does not support `labelIcon` (asserts in debug).

## [1.0.6]

### Added
- Official website at [caravaggioui.com](https://caravaggioui.com).
- Live browser demo at [caravaggioui.com/demo/](https://caravaggioui.com/demo/) — interactive example app built for web with `--dart-define=preview=true`.
- GitHub Actions workflow to deploy the static site and rebuild the web demo on push to `main`.

### Changed
- **pubspec.yaml**: `homepage` points to [caravaggioui.com](https://caravaggioui.com); added `repository` and `issue_tracker` links.
- **README**: added website and live demo links, plus a dedicated Live demo section.

## [1.0.5]

### Changed
- **CButton.outlined**: default `elevation` is now `0` (was `1`).

## [1.0.4]

### Added
- **CScaffold**: design-system scaffold with gradient background, scroll-linked app bar overlay, scroll-aware title, and configurable default back pill.
  - `scrollOverlayColor` (`Color?`) — top scroll overlay gradient tint; null uses `CColors.secondaryColorLight`.
  - `backButtonScrolledBackgroundColor` (`Color?`) — back pill background when scrolled; null uses `CColors.secondaryColor`.
  - `backButtonScrolledBackgroundAlpha` (`double`, default `0.7`) — opacity of the scrolled back pill background.
  - `backButtonTopBackgroundAlpha` (`double`, default `0.5`) — white back pill opacity at scroll offset 0.
  - Also: `hideTitleOnScroll`, `titleAlignment`, `bodyBuilder`, `scrollController`, `backgroundGradient`, `backgroundLayers`, and related back-pill options.
- **CTabs**: rounded pill tab bar with optional swipe navigation (`fromLabels` factory, `enableSwipe`, `contentHeight`).
- **CPopup** / **showCPopup**: centered modal dialog with gradient icon header, optional body, and action row.
- **CModalBottomSheet** / **showCModalBottomSheet**: bottom sheet with the same header pattern as [CPopup].
- **CToast**: overlay toasts with semantic variants (`error`, `success`, `warning`, `info`) and top/bottom positioning via [CToastScope].
- **CWrapper**: loading overlay wrapper with optional scrim, message, and custom loader.
- **CIconBadge** and **CPopupHeader**: shared icon header used by popups, bottom sheets, and tiles.
- **CCarousel**: rounded carousel card with two layouts (`stacked`, `overlay`) and simplified factories (`stackedSimple`, `overlaySimple`).
  - Header: one of image ([Widget] or [ImageProvider]), [LinearGradient], or [Color]; fallback `CGradient.primaryToSecondary`.
  - Content slots: `title`, optional `subtitle`, `description`, `bottom`, and top-left `tags`.
  - `backgroundColor`: content background in stacked mode; scrim base in overlay mode.
  - `onTap`: optional tap handler; `aspectRatio` (default `16 / 9`); required `width`.
- **CTagChip**: shared text badge for [CCarousel] and [CTile] tags (`normal` and `overlay` variants).
- **CTile**: rounded list/modal row with leading, center slots (`header`, `content`, `footer`), and optional trailing chevron.
  - Factories: `simple`, `withDateTime` (header date/time), and `icon` shortcut.
  - `tags` populate the header; `onTap` enables tap + default chevron; intrinsic height.
- **CColorsBuilder**: fluent builder for runtime primary/secondary color updates.
- **CaravaggioUI.updateColors()** and **colorsListenable** for live theme color changes.
- **CButton**: `CButtonIconAlignment`, `CButtonHintSize`, optional press animation, and customizable gradient text color.

### Changed
- **CDatePicker** moved to the `caravaggio_calendar_picker` package and is re-exported from `caravaggio_ui`.

## [1.0.3]

### Added
- **CLoader**: new animated loaders with three styles:
  - `CLoader.bouncing()` — bouncing dots animation
  - `CLoader.orbit()` — dots orbiting in a circle
  - `CLoader.pulsing()` — pulsing dots animation
- Customization: `color` and `numberOfDots` (default 3) for all loaders. For bouncing and pulsing types, `numberOfDots` is limited to at most 5.

### Fixed
- Animation intervals for bouncing and pulsing loaders now scale correctly with `numberOfDots` and stay within valid range, avoiding assertion errors with many dots.

## [1.0.2]

- Added support to explicitly set light and dark variants for primary and secondary colors in `CaravaggioUI.initialize`.
- Improved `MaterialColor` generation to respect custom light/dark overrides when provided.
- Added `DatePicker` and `TimePicker` components to the library.

## [1.0.1]

- Minor fixes.

## [1.0.0] - 2025-09-02
First stable release of the **Caravaggio UI** package.  
Includes significant updates compared to `0.0.13`:

### Added
- Introduced `CColors` and `CUI` classes for simpler and cleaner access to colors and theme.
- Added the ability to initialize the theme with custom primary and secondary colors via `CaravaggioUI.initialize`.
- Optional support for the `fontFamily` property in the theme.
- Added handling of “onPrimary” and “onSecondary” colors with Light/Dark variants.
- Improved inline documentation with DartDoc comments.

### Changed
- Getters in `CaravaggioUI.instance` for colors have been deprecated in favor of `CColors` and `CUI`.
- Improved handling of `MaterialColor` for primary and secondary colors.
- Theme updated with Material 3 support (`useMaterial3: true`).
- Improved consistency between main colors and Light/Dark variants.
- `scaffoldBackgroundColor` handling can now be customized.

### Deprecated
- All direct color getters in `CaravaggioUI.instance` (`primaryColor`, `secondaryColor`, `onPrimaryColor`, etc.) are now marked as `@Deprecated` and replaced by `CColors`.

### Removed
- No significant removals: all previous APIs remain compatible via deprecated getters.

### Fixed
- Minor bugs in generating “onPrimary” and “onSecondary” colors for Light/Dark variants.
- Fixed references to `MaterialColor[200]` and `MaterialColor[800]` to avoid null exceptions.

---

## [0.0.13] - 2025-08-01
- Previous beta version with API for `CaravaggioUI.instance` and basic primary/secondary color handling.
- Initial theme and widget helper functionality.
- Minimal documentation.

## [0.0.12]

- `CText` bugfix

## [0.0.11]

- Added `flex` parameter to `CTableCell`.
- In `CTableHeader`, the `values` property is now a list of `CTableCell` instead of a list of `String`.

## [0.0.10]

- In the `CTableRow` class, the `values` property is now a list of `CTableCell` instead of a list of `String`. Each `CTableCell` can have either a `child` (Widget) or `text` (String).

## [0.0.9]

- Refactored `CircularIndicator` to use the new `CircularValue` class for value representation.
- Replaced previous parameters in `CircularIndicator.single(int currentValue, int maxValue)` with `CircularIndicator.single(CircularValue value)`.
- Applied the same change to `CircularIndicator.double`, now accepting `CircularValue` instances.
- Introduced `CircularIndicator.percent`, which displays a single indicator with the percentage value shown at the center and between the labels.

## [0.0.8]

Initial version
