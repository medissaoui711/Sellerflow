import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sellerflow/app.dart';

void main() {
  testWidgets('App renders landing page', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: SellerFlowApp()),
    );

    expect(find.text('SellerFlow'), findsWidgets);
  });
}
