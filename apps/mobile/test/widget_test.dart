import 'package:flutter_test/flutter_test.dart';
import 'package:northline/money.dart';
void main() {
  test('formatCents', () { expect(formatCents(18420), contains('184')); });
}
