enum MessageStatus { sending, sent, seen }

class ChatMessage {
  final String id;
  final String text;
  final bool isMe;
  final DateTime createdAt;
  final String senderName;
  final String? senderAvatarUrl;
  final MessageStatus status;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isMe,
    required this.createdAt,
    required this.senderName,
    this.senderAvatarUrl,
    required this.status,
  });
}
