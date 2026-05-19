import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/models/message.dart';

void main() {
  group('Message', () {
    test('fromJson creates Message correctly', () {
      final json = {
        'id': '123',
        'sender': 'Alice',
        'text': 'Hello!',
        'timestamp': '2024-01-01T10:00:00.000Z',
      };

      final message = Message.fromJson(json);

      expect(message.id, '123');
      expect(message.sender, 'Alice');
      expect(message.text, 'Hello!');
    });

    test('toJson serializes Message correctly', () {
      final message = Message(
        id: '123',
        sender: 'Alice',
        text: 'Hello!',
        timestamp: DateTime(2024, 1, 1, 10),
      );

      final json = message.toJson();

      expect(json['id'], '123');
      expect(json['sender'], 'Alice');
      expect(json['text'], 'Hello!');
    });

    test('Message can be created with all fields', () {
      final now = DateTime.now();
      final message = Message(
        id: 'msg1',
        sender: 'Bob',
        text: 'Test message',
        timestamp: now,
      );

      expect(message.id, 'msg1');
      expect(message.sender, 'Bob');
      expect(message.text, 'Test message');
      expect(message.timestamp, now);
    });
  });
}
