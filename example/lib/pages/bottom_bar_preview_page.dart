import 'package:caravaggio_ui/caravaggio_ui.dart';
import 'package:caravaggio_ui_app/widgets/demo_scaffold_title.dart';
import 'package:caravaggio_ui_app/widgets/scaffold.dart';
import 'package:flutter/material.dart';

class BottomBarPreviewPage extends StatefulWidget {
  const BottomBarPreviewPage({super.key});

  @override
  State<BottomBarPreviewPage> createState() => _BottomBarPreviewPageState();
}

class _BottomBarPreviewPageState extends State<BottomBarPreviewPage> {
  int _index = 0;

  static const _labels = ['Schede', 'Allenati', 'Report', 'Profilo'];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      title: demoScaffoldTitle('Bottom bar'),
      showAppDrawer: false,
      showBackgroundLayers: false,
      backgroundGradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF071210),
          Color(0xFF0C1C19),
          Color(0xFF10241F),
        ],
      ),
      bottomBar: CBottomBar(
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
        items: const [
          CBottomBarItem(
            icon: Icons.format_list_bulleted,
            label: 'Schede',
          ),
          CBottomBarItem(
            icon: Icons.fitness_center,
            label: 'Allenati',
          ),
          CBottomBarItem(
            icon: Icons.bar_chart_rounded,
            label: 'Report',
          ),
          CBottomBarItem(
            icon: Icons.person_outline,
            selectedIcon: Icons.person,
            label: 'Profilo',
          ),
        ],
      ),
      bodyBuilder: (context, topPadding) {
        return ListView(
          padding: EdgeInsets.only(
            top: topPadding + 24,
            left: 16,
            right: 16,
            bottom: 24,
          ),
          children: [
            CText.body(
              'Voce selezionata: ${_labels[_index]}',
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        );
      },
    );
  }
}
