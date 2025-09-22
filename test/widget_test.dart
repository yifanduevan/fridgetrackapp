import 'package:flutter_test/flutter_test.dart';

import 'package:fridgetrackapp/main.dart';

void main() {
  testWidgets('Inventory dashboard renders seeded items', (tester) async {
    await tester.pumpWidget(const FridgeTrackApp());
    await tester.pumpAndSettle();

    expect(find.text('Fridge Inventory'), findsOneWidget);
    expect(find.text('Total items: 3'), findsOneWidget);
    expect(find.text('Fresh Strawberries'), findsOneWidget);
  });
}
