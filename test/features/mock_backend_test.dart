import 'package:feeltok/core/network/mock_session.dart';
import 'package:feeltok/features/auth/data/auth_repository.dart';
import 'package:feeltok/features/invite/data/invite_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('any code is accepted while the backend is mocked', () async {
    expect(await InviteRepository().verify('ZZZ999'), isTrue);
  });

  test('mock sign-in marks the session as signed in', () async {
    MockSession.isSignedIn.value = false;
    await AuthRepository().signIn(email: 'amara@example.com', password: 'x');
    expect(MockSession.isSignedIn.value, isTrue);
  });
}
