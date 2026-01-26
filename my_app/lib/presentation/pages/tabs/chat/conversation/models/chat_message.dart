enum MessageStatus { sending, sent, seen }

class ChatMessage {
  final String id;
  final String text;
  final bool isMe;
  final DateTime createdAt;
  final MessageStatus status;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isMe,
    required this.createdAt,
    required this.status,
  });
}
