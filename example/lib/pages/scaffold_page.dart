import 'package:caravaggio_ui/caravaggio_ui.dart';
import 'package:caravaggio_ui_app/pages/bottom_bar_preview_page.dart';
import 'package:caravaggio_ui_app/pages/demo_pages.dart';
import 'package:caravaggio_ui_app/pages/scaffold_preview_page.dart';
import 'package:caravaggio_ui_app/widgets/demo_scaffold_title.dart';
import 'package:caravaggio_ui_app/widgets/scaffold.dart';
import 'package:caravaggio_ui_app/widgets/section.dart';
import 'package:flutter/material.dart';

class ScaffoldPage extends StatefulWidget {
  const ScaffoldPage({super.key});

  @override
  State<ScaffoldPage> createState() => _ScaffoldPageState();
}

class _ScaffoldPageState extends State<ScaffoldPage> {
  final bool _hideTitleOnScroll = true;
  final Alignment _titleAlignment = Alignment.center;

  void _openPreview() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const ScaffoldBackButtonPreviewPage(),
      ),
    );
  }

  void _openBottomBarPreview() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const BottomBarPreviewPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      demoPageId: DemoPageId.scaffold,
      title: demoScaffoldTitleFor(DemoPageId.scaffold),
      hideTitleOnScroll: _hideTitleOnScroll,
      titleAlignment: _titleAlignment,
      bodyBuilder: (context, topPadding) {
        return Sections(
          padding: EdgeInsets.only(
              top: topPadding + 12, left: 16, right: 16, bottom: 12),
          sections: [
            Section(
              title: 'CScaffold vs CustomScaffold',
              icon: Icons.compare_arrows,
              items: [
                (
                  'Library vs example app',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CText.body(
                        'CScaffold is the design-system scaffold: gradient background, '
                        'scroll-linked app bar overlay, optional scroll-aware title, and '
                        'configurable back button (alpha, scrolled color, border, icon). '
                        'Use scrollOverlayColor to tint the top fade while scrolling.',
                        size: TextSize.small,
                      ),
                      const SizedBox(height: 8),
                      CText.body(
                        'CustomScaffold (this example app) wraps CScaffold and adds animated '
                        'pattern assets in backgroundLayers. Other demo pages use CustomScaffold; '
                        'use CScaffold directly when you bring your own background layers.',
                        size: TextSize.small,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Section(
              title: 'Preview',
              icon: Icons.preview_outlined,
              items: [
                (
                  'Back button live preview',
                  CButton.elevated(
                    onPressed: _openPreview,
                    child: CText.label('Open preview'),
                  ),
                ),
              ],
            ),
            Section(
              title: 'Bottom navigation',
              icon: Icons.border_bottom,
              items: [
                (
                  'CBottomNavigationBar',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CText.body(
                        'Pass bottomBar to CScaffold (or CustomScaffold). The body sits above the bar. '
                        'The bar reports the tapped index; the page owns the current one.',
                        size: TextSize.small,
                      ),
                      const SizedBox(height: 8),
                      CButton.elevated(
                        onPressed: _openBottomBarPreview,
                        child: CText.label('Open bottom navigation'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Section(
              title: 'Scroll & back pill',
              icon: Icons.tune,
              items: [
                (
                  'Customization',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CText.body(
                        'scrollOverlayColor tints the top gradient overlay (default: '
                        'CColors.secondaryColorLight). Back pill at rest uses white with '
                        'backButtonTopBackgroundAlpha; after scroll it lerps to '
                        'backButtonScrolledBackgroundColor with backButtonScrolledBackgroundAlpha.',
                        size: TextSize.small,
                      ),
                      const SizedBox(height: 8),
                      CButton.elevated(
                        onPressed: _openPreview,
                        child: CText.label('Tune live in preview'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Section(
              title: 'bodyBuilder & topPadding',
              icon: Icons.padding,
              items: [
                (
                  'Scroll padding',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CText.body(
                        'Pass bodyBuilder to apply topPadding on your scrollable '
                        '(ListView, CustomScrollView, Sections, …). '
                        'Or read CScaffold.topPaddingOf(context) inside the body tree.',
                        size: TextSize.small,
                      ),
                      const SizedBox(height: 8),
                      CText.body(
                        'Current topPadding: ${topPadding.toStringAsFixed(0)}',
                        size: TextSize.small,
                      ).primary,
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
