import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:animatedpagerouter/firebase_service/auth_service.dart';

// Mock class
class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUserCredential extends Mock implements UserCredential {}

class MockUser extends Mock implements User {}

void main() {
  late MockFirebaseAuth mockFirebaseAuth;
  late AuthService authService;

  setUpAll(() {
    mockFirebaseAuth = MockFirebaseAuth();
    authService = AuthService.test(mockFirebaseAuth);
  });

  group('AuthService Tests', () {
    test('signIn returns a User on success', () async {
      final mockUser = MockUser();
      final mockUserCredential = MockUserCredential();

      when(mockUserCredential.user).thenReturn(mockUser);

      when(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'), // Use any() instead of argThat()
          password: any(named: 'password'), // Use any() here as well
        ),
      ).thenAnswer((_) async => mockUserCredential);

      final user = await authService.signIn('test@mail.com', '123456');

      expect(user, isNotNull);
      expect(user, mockUser);
      print("✅ signIn test passed");
    });

    test('signUp returns a User on success', () async {
      final mockUser = MockUser();
      final mockUserCredential = MockUserCredential();

      when(mockUserCredential.user).thenReturn(mockUser);

      when(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      )
      // Your thenAnswer was correct before. It should return the Future.
      .thenAnswer((_) async => mockUserCredential);

      final user = await authService.signUp('new@mail.com', 'abcdef');

      expect(user, isNotNull);
      expect(user, mockUser);
      print("✅ signUp test passed");
    });

    test('signOut should call FirebaseAuth.signOut', () async {
      when(mockFirebaseAuth.signOut()).thenAnswer((_) async => null);

      await authService.signOut();

      verify(mockFirebaseAuth.signOut()).called(1);
      print("✅ signOut test passed");
    });

    test('signIn throws exception on failure', () async {
      when(
        mockFirebaseAuth.signInWithEmailAndPassword(
          email: argThat(isA<String>(), named: 'email'),
          password: argThat(isA<String>(), named: 'password'),
        ),
      ).thenThrow(
        FirebaseAuthException(
          code: 'user-not-found',
          message: 'User not found',
        ),
      );

      expect(
        () => authService.signIn('wrong@mail.com', 'wrongpass'),
        throwsA(isA<FirebaseAuthException>()),
      );
      print("⚠️ signIn failure test passed");
    });
  });
}
