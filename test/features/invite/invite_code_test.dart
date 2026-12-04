import 'package:feeltok/features/invite/domain/invite_code.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('clean removes the dash and upper-cases', () {
    expect(InviteCode.clean('abc-123'), 'ABC123');
  });

  test('isComplete needs six letters or digits', () {
    expect(InviteCode.isComplete('ABC-123'), isTrue);
    expect(InviteCode.isComplete('ABC12'), isFalse);
    expect(InviteCode.isComplete(''), isFalse);
  });
}
