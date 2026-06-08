import 'package:burj/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('boots to the main menu and can enter a level', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: BurjApp()));
    await tester.pump();

    // Main Menu shows the PLAY button label and the selected level name.
    expect(find.text('PLAY'), findsOneWidget);
    expect(find.text('MORE LEVELS'), findsOneWidget);

    // Enter the level; the game view should build and tick without throwing.
    await tester.tap(find.text('PLAY'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 16));

    expect(tester.takeException(), isNull);
  });

  testWidgets('level select shows a world grid', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: BurjApp()));
    await tester.pump();

    await tester.tap(find.text('MORE LEVELS'));
    await tester.pumpAndSettle();

    expect(find.text('INTRO'), findsOneWidget);
    expect(find.text('001'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
