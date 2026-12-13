import 'package:flutter_test/flutter_test.dart';
import 'package:sports_activities_arabic/main.dart';

void main() {
  testWidgets('يظهر عنوان التطبيق والأنشطة الأساسية', (tester) async {
    await tester.pumpWidget(const SportsActivitiesApp());
    expect(find.text('ركوب الخيل'), findsWidgets);
    expect(find.text('التفاصيل'), findsOneWidget);
  });
}
