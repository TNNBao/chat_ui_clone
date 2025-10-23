import 'message.dart';

class Chat {
  final String id;
  final String name;
  final String avatarUrl;
  final List<Message> messages;

  Chat({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.messages,
  });
}
