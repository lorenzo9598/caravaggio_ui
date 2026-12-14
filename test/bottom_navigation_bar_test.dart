import 'package:caravaggio_ui/caravaggio_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    CaravaggioUI.initialize(
      primaryColor: const Color(0xFF406565),
      secondaryColor: const Color(0xFFC4A35A),
      fontFamily: 'Roboto',
    );
  });

  testWidgets('tapping a destination reports its index', (tester) async {
    var selected = 0;

    await tester.pumpWidget(
      MaterialApp(
        theme: CUI.themeData,
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              return CBottomNavigationBar(
                currentIndex: selected,
                onTap: (index) => setState(() => selected = index),
                items: const [
                  CBottomNavigationBarItem(
                    icon: Icons.home_outlined,
                    label: 'Home',
                  ),
                  CBottomNavigationBarItem(icon: Icons.search, label: 'Cerca'),
                  CBottomNavigationBarItem(
                    icon: Icons.person_outline,
                    label: 'Profilo',
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    await tester.tap(find.text('Profilo'));
    await tester.pumpAndSettle();

    expect(selected, 2);
  });

  testWidgets('custom radius is applied to the capsule', (tester) async {
    const customRadius = AppRadius.m;

    await tester.pumpWidget(
      MaterialApp(
        theme: CUI.themeData,
        home: Scaffold(
          body: CBottomNavigationBar(
            currentIndex: 0,
            onTap: (_) {},
            radius: customRadius,
            itemRadius: AppRadius.s,
            items: const [
              CBottomNavigationBarItem(
                icon: Icons.home_outlined,
                label: 'Home',
              ),
              CBottomNavigationBarItem(icon: Icons.search, label: 'Cerca'),
            ],
          ),
        ),
      ),
    );

    final decorated =
        tester.widgetList<DecoratedBox>(find.byType(DecoratedBox)).firstWhere(
      (box) {
        final decoration = box.decoration;
        return decoration is BoxDecoration &&
            decoration.borderRadius == const BorderRadius.all(customRadius);
      },
    );
    final decoration = decorated.decoration as BoxDecoration;
    expect(decoration.borderRadius, const BorderRadius.all(customRadius));

    final label = tester.widget<Text>(find.text('Home'));
    expect(label.style?.fontFamily, 'Roboto');
  });
}
