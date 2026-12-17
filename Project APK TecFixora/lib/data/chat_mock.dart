class ChatMessage {
  const ChatMessage({required this.text, required this.time, required this.me});

  final String text;
  final String time;
  final bool me;

  Map<String, dynamic> toJson() {
    return {'text': text, 'time': time, 'me': me};
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      text: json['text'] as String? ?? '',
      time: json['time'] as String? ?? '',
      me: json['me'] as bool? ?? false,
    );
  }
}

List<ChatMessage> createInitialChatMessages(String technicianName) {
  return [
    ChatMessage(
      me: false,
      text: 'Halo, saya $technicianName. Ada yang bisa saya bantu?',
      time: '09.15',
    ),
  ];
}
