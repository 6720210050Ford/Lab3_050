import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lot03_050/main.dart';

void main() {
  testWidgets('Shows participation list and activity details on tap', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('My Participations'), findsOneWidget);
    expect(find.text('ชื่อผู้ใช้: worrapon 6720210050'), findsOneWidget);
    expect(
      find.text('กิจกรรมที่ลงทะเบียนทั้งหมด: 5 รายการ'),
      findsOneWidget,
    );
    expect(find.text('Leadership Camp 2025'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsAtLeastNWidgets(1));
    expect(find.byType(ListView), findsOneWidget);

    await tester.tap(find.text('Leadership Camp 2025'));
    await tester.pump();
    expect(
      find.textContaining('รายละเอียด: ค่ายพัฒนาศักยภาพความเป็นผู้นำนิสิต'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      find.text('Digital Skill Training'),
      300,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('Digital Skill Training'), findsOneWidget);
  });
}
