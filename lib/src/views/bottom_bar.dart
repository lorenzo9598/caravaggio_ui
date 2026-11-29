import 'dart:ui';

import 'package:caravaggio_ui/src/themes/theme.dart';
import 'package:caravaggio_ui/src/utils/app_spacing.dart';
import 'package:flutter/material.dart';

/// One destination in a [CBottomBar].
class CBottomBarItem {
  /// Creates a bottom-bar destination.
  const CBottomBarItem({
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
/// Visual model: inset capsule with frosted dark surface, muted inactive
/// destinations, and a rounded chip on the selected one (theme colors).
class CBottomBar extends StatelessWidget {
  /// Creates a bottom bar.
  const CBottomBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  })  : assert(
          items.length >= 2 && items.length <= 5,
          'CBottomBar accepts 2 to 5 items',
        ),
        assert(
          currentIndex >= 0 && currentIndex < items.length,
          'currentIndex is out of range',
        );

  /// Destinations, from left to right.
  final List<CBottomBarItem> items;

  /// Index of the selected destination.
  final int currentIndex;

  /// Called with the index of the tapped destination.
  final ValueChanged<int> onTap;

  static const double _barRadius = 36;
  static const double _chipRadius = 18;

  @override
  Widget build(BuildContext context) {
    final barFill = Color.alphaBlend(
      CColors.primaryColor.withValues(alpha: 0.28),
      const Color(0xE6101413),
    );
    final borderColor = Colors.white.withValues(alpha: 0.14);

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
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_barRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: barFill,
                  borderRadius: BorderRadius.circular(_barRadius),
                  border: Border.all(color: borderColor, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.28),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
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
                          child: _CBottomBarDestination(
                            item: items[index],
                            selected: index == currentIndex,
                            chipRadius: _chipRadius,
                            onTap: () => onTap(index),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CBottomBarDestination extends StatelessWidget {
  const _CBottomBarDestination({
    required this.item,
    required this.selected,
    required this.chipRadius,
    required this.onTap,
  });

  final CBottomBarItem item;
  final bool selected;
  final double chipRadius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Bright accent on a muted dark chip (same structure as floating app shells).
    final selectedFg = CColors.primaryColor;
    final unselectedFg = Colors.white.withValues(alpha: 0.55);
    final color = selected ? selectedFg : unselectedFg;
    final chipColor = selected
        ? Color.alphaBlend(
            CColors.primaryColor.withValues(alpha: 0.22),
            const Color(0xCC0A1614),
          )
        : Colors.transparent;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(chipRadius),
        splashColor: selectedFg.withValues(alpha: 0.12),
        highlightColor: selectedFg.withValues(alpha: 0.06),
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
              borderRadius: BorderRadius.circular(chipRadius),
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
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.15,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: color,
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
