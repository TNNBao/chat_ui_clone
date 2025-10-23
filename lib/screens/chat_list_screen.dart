import 'package:flutter/material.dart';
import '../models/chat.dart';
import 'chat_screen.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final List<Chat> _chats = [
    Chat(
      id: '1',
      name: 'New Chat 1',
      avatarUrl: 'https://i.pravatar.cc/150?img=1',
      messages: [],
    ),
    Chat(
      id: '2',
      name: 'New Chat 2',
      avatarUrl: 'https://i.pravatar.cc/150?img=2',
      messages: [],
    ),
  ];

  void _addNewChat() {
    setState(() {
      _chats.add(
        Chat(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: 'New Chat ${_chats.length + 1}',
          avatarUrl: 'https://i.pravatar.cc/150?img=${_chats.length + 3}',
          messages: [],
        ),
      );
    });
  }

  void _openChat(Chat chat) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(chat: chat)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats"),
        backgroundColor: Colors.blueAccent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewChat,
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: _chats.length,
        itemBuilder: (context, index) {
          final chat = _chats[index];
          final lastMessage = chat.messages.isNotEmpty
              ? chat.messages.last.text
              : "No messages yet";

          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(chat.avatarUrl),
            ),
            title: Text(chat.name),
            subtitle: Text(
              lastMessage,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () => _openChat(chat),
          );
        },
      ),
    );
  }
}
