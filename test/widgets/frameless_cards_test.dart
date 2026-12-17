import 'package:fjelia/widgets/app_widgets.dart';
import 'package:fjelia/widgets/metric_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Cards without frame, background or glow on the black page; whatever can
/// be tapped says so with its chevron (17 Dec 2026).
void main() {
  Future<void> show(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(width: 360, child: SingleChildScrollView(child: child)),
      ),
    ),
  );

  int chevrons() => find
      .byWidgetPredicate(
        (w) => w is Icon && w.icon == Icons.chevron_right,
      )
      .evaluate()
      .length;

  testWidgets('a section: no frame or background', (tester) async {
    await show(
      tester,
      const SectionCard(
        title: 'Health',
        accent: [Colors.teal, Colors.blue],
        child: Text('body'),
      ),
    );
    final material = tester.widget<Material>(
      find.descendant(
        of: find.byType(SectionCard),
        matching: find.byType(Material),
      ),
    );
    expect(material.color, Colors.transparent);
    expect(material.shape, isNull);
    expect(chevrons(), 0, reason: 'not tappable');
  });

  testWidgets('tappable sections and tiles show their chevron', (
    tester,
  ) async {
    await show(
      tester,
      Column(
        children: [
          SectionCard(title: 'Weight', onTap: () {}, child: const Text('a')),
          SectionCard(onTap: () {}, child: const Text('no title')),
          MetricCard(label: 'RHR', value: '50', onTap: () {}),
          FigureTile(
            icon: Icons.favorite,
            name: 'HRV',
            value: '38',
            color: Colors.green,
            onTap: () {},
          ),
          const MetricCard(label: 'Not tappable', value: '1'),
        ],
      ),
    );
    expect(chevrons(), 4);
  });
}
