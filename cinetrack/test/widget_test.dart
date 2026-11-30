import 'package:flutter_test/flutter_test.dart';

import 'package:cinetrack/main.dart';

void main() {
  testWidgets('CineTrack app shows the app title', (WidgetTester tester) async {
    await tester.pumpWidget(const CineTrackApp());

    expect(find.text('CineTrack'), findsOneWidget);
  });
}
