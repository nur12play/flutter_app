import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/index.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() => _instance;

  FirebaseService._internal();

  final List<Message> _messages = [];
  late final StreamController<List<Message>> _messagesController =
      StreamController<List<Message>>.broadcast();

  Future<void> initializeFirebase() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Stream<List<Message>> getMessagesStream() => _messagesController.stream;

  Future<void> sendMessage(String sender, String text) async {
    if (text.isEmpty) return;

    final message = Message(
      id: const Uuid().v4(),
      sender: sender,
      text: text,
      timestamp: DateTime.now(),
    );

    _messages.add(message);
    _messagesController.add(List<Message>.from(_messages));

    await Future.delayed(const Duration(milliseconds: 100));
  }

  List<Message> getMessagesSnapshot() => List<Message>.from(_messages);

  void dispose() {
    _messagesController.close();
  }
}
