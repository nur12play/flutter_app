import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/services/firebase_service.dart';

void main() {
  group('FirebaseService', () {
    late FirebaseService firebaseService;

    setUp(() {
      firebaseService = FirebaseService();
    });

    test('singleton returns same instance', () {
      final service1 = FirebaseService();
      final service2 = FirebaseService();
      expect(identical(service1, service2), true);
    });

    test('initializeFirebase completes without error', () async {
      await firebaseService.initializeFirebase();
      expect(true, true);
    });

    test('sendMessage adds message', () async {
      await firebaseService.initializeFirebase();
      final initialCount = firebaseService.getMessagesSnapshot().length;

      firebaseService.sendMessage('Alice', 'Hello!');

      await Future.delayed(const Duration(milliseconds: 200));
      final messages = firebaseService.getMessagesSnapshot();
      expect(messages.length, greaterThan(initialCount));
      expect(messages.last.sender, 'Alice');
      expect(messages.last.text, 'Hello!');
    });

    test('getMessagesStream emits messages', () async {
      await firebaseService.initializeFirebase();

      final stream = firebaseService.getMessagesStream();
      expect(stream, emits(isA<List>()));

      firebaseService.sendMessage('Bob', 'Hi!');
    });

    test('empty message is not sent', () async {
      await firebaseService.initializeFirebase();
      final initialCount = firebaseService.getMessagesSnapshot().length;

      firebaseService.sendMessage('Alice', '');

      await Future.delayed(const Duration(milliseconds: 200));
      final messages = firebaseService.getMessagesSnapshot();
      expect(messages.length, initialCount);
    });
  });
}
