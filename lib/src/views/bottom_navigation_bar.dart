import 'package:caravaggio_ui/src/generics/fonts.dart';
import 'package:caravaggio_ui/src/themes/theme.dart';
import 'package:caravaggio_ui/src/utils/app_radius.dart';
import 'package:caravaggio_ui/src/utils/app_spacing.dart';
import 'package:flutter/material.dart';

/// Default capsule radius for [CBottomNavigationBar].
const Radius defaultBottomBarRadius = AppRadius.m;

/// Default selected-destination chip radius for [CBottomNavigationBar].
const Radius defaultBottomBarItemRadius = AppRadius.m;

/// One destination in a [CBottomNavigationBar].
class CBottomNavigationBarItem {
  /// Creates a bottom-navigation destination.
  const CBottomNavigationBarItem({
    required this.icon,
    required this.label,
    this.selectedIcon,
  });

  /// Icon shown when this destination is not selected.
  final IconData icon;

  /// Icon shown when this destination is selected.
  ///
  /// Falls back to [icon] when null.
  final IconData? selectedIcon;

  /// Short label under the icon. Kept to one line.
  final String label;
}

/// Floating pill bottom navigation for the app shell.
///
/// Pass it to [CScaffold] via `bottomBar`. Two to five items. The bar does not
/// change routes by itself: [onTap] reports the tapped index and the parent
/// owns [currentIndex].
///
/// Visual model (same tokens as [CTabs]): light primary-tinted capsule, muted
/// inactive destinations, primary chip + on-primary foreground when selected.
/// Labels use [CText.label] so font family/size follow [ThemeData].
class CBottomNavigationBar extends StatelessWidget {
  /// Creates a bottom navigation bar.
  const CBottomNavigationBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.radius = defaultBottomBarRadius,
    this.itemRadius = defaultBottomBarItemRadius,
    this.backgroundColor,
    this.borderColor,
    this.shadowColor,
  })  : assert(
          items.length >= 2 && items.length <= 5,
          'CBottomNavigationBar accepts 2 to 5 items',
        ),
        assert(
          currentIndex >= 0 && currentIndex < items.length,
          'currentIndex is out of range',
        );

  /// Destinations, from left to right.
  final List<CBottomNavigationBarItem> items;

  /// Index of the selected destination.
  final int currentIndex;

  /// Called with the index of the tapped destination.
  final ValueChanged<int> onTap;

  /// Corner radius of the floating capsule. Default: [defaultBottomBarRadius]
  /// ([AppRadius.m]).
  final Radius radius;

  /// Corner radius of the selected destination chip. Default:
  /// [defaultBottomBarItemRadius] ([AppRadius.m]).
  final Radius itemRadius;

  /// Background color of the bottom navigation bar. Default: [CColors.primaryColor.withValues(alpha: 0.08)]
  final Color? backgroundColor;

  /// Border color of the bottom navigation bar. Default: [CColors.primaryColor.withValues(alpha: 0.14)]
  final Color? borderColor;

  /// Shadow color of the bottom navigation bar. Default: [CColors.primaryColor.withValues(alpha: 0.12)]
  final Color? shadowColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedForeground =
        theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.65) ??
            Colors.grey;
    final barBorderRadius = BorderRadius.all(radius);

    final Color backgroundColor =
        this.backgroundColor ?? CColors.primaryColor.withValues(alpha: 0.08);
    final Color borderColor =
        this.borderColor ?? CColors.primaryColor.withValues(alpha: 0.14);
    final Color shadowColor =
        this.shadowColor ?? CColors.primaryColor.withValues(alpha: 0.12);

    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.sm,
            AppSpacing.xl,
            AppSpacing.lg,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: barBorderRadius,
              border: Border.all(
                color: borderColor,
              ),
              boxShadow: [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  for (var index = 0; index < items.length; index++)
                    Expanded(
                      child: _CBottomNavigationBarDestination(
                        item: items[index],
                        selected: index == currentIndex,
                        itemRadius: itemRadius,
                        selectedFg: CColors.onPrimaryColor,
                        unselectedFg: mutedForeground,
                        onTap: () => onTap(index),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CBottomNavigationBarDestination extends StatelessWidget {
  const _CBottomNavigationBarDestination({
    required this.item,
    required this.selected,
    required this.itemRadius,
    required this.selectedFg,
    required this.unselectedFg,
    required this.onTap,
  });

  final CBottomNavigationBarItem item;
  final bool selected;
  final Radius itemRadius;
  final Color selectedFg;
  final Color unselectedFg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? selectedFg : unselectedFg;
    final chipColor = selected ? CColors.primaryColor : Colors.transparent;
    final chipBorderRadius = BorderRadius.all(itemRadius);

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: chipBorderRadius,
        splashColor: CColors.primaryColor.withValues(alpha: 0.12),
        highlightColor: CColors.primaryColor.withValues(alpha: 0.06),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: chipColor,
              borderRadius: chipBorderRadius,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  selected ? (item.selectedIcon ?? item.icon) : item.icon,
                  color: color,
                  size: 22,
                ),
                const SizedBox(height: AppSpacing.xxs),
                CText.label(
                  item.label,
                  size: TextSize.small,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: color,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
