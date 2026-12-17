import 'package:flutter/foundation.dart';

import '../data/local_store.dart';
import '../data/mock_data.dart';

class ChatStore extends ChangeNotifier {
  ChatStore._();

  static final ChatStore instance = ChatStore._();

  final Map<String, List<ChatMessage>> _conversations =
      <String, List<ChatMessage>>{};

  List<ChatMessage> messagesFor(String conversationId) {
    return List<ChatMessage>.unmodifiable(
      _conversations[conversationId] ?? const <ChatMessage>[],
    );
  }

  Future<void> loadConversation(
    String conversationId, {
    required List<ChatMessage> initialMessages,
  }) async {
    if (_conversations.containsKey(conversationId)) return;

    final records = await LocalStore.instance.readList('chat.$conversationId');
    final messages = records
        .map(ChatMessage.fromJson)
        .where((message) => message.text.isNotEmpty)
        .toList();

    _conversations[conversationId] = messages.isNotEmpty
        ? messages
        : List<ChatMessage>.from(initialMessages);

    if (messages.isEmpty) {
      await _save(conversationId);
    }

    notifyListeners();
  }

  Future<void> addMessage(String conversationId, ChatMessage message) async {
    final messages = _conversations.putIfAbsent(
      conversationId,
      () => <ChatMessage>[],
    );
    messages.add(message);

    await _save(conversationId);
    notifyListeners();
  }

  Future<void> _save(String conversationId) async {
    final messages = _conversations[conversationId] ?? const <ChatMessage>[];

    await LocalStore.instance.writeList(
      'chat.$conversationId',
      messages.map((message) => message.toJson()).toList(),
    );
  }
}
